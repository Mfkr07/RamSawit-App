import 'dart:async';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:transaksi_sawit_app/core/database/app_database.dart';
import 'package:transaksi_sawit_app/core/supabase_client.dart';
import 'package:transaksi_sawit_app/core/utils/app_exception_helper.dart';

/// Status koneksi & sinkronisasi
enum SyncStatus {
  idle,
  syncing,
  offline,
  error,
}

/// State sinkronisasi untuk UI
class SyncEngineState {
  final SyncStatus status;
  final int unsyncedCount;
  final DateTime? lastSyncTime;
  final String? errorMessage;
  final bool isOnline;

  const SyncEngineState({
    this.status = SyncStatus.idle,
    this.unsyncedCount = 0,
    this.lastSyncTime,
    this.errorMessage,
    this.isOnline = true,
  });

  SyncEngineState copyWith({
    SyncStatus? status,
    int? unsyncedCount,
    DateTime? lastSyncTime,
    String? errorMessage,
    bool? isOnline,
  }) {
    return SyncEngineState(
      status: status ?? this.status,
      unsyncedCount: unsyncedCount ?? this.unsyncedCount,
      lastSyncTime: lastSyncTime ?? this.lastSyncTime,
      errorMessage: errorMessage,
      isOnline: isOnline ?? this.isOnline,
    );
  }
}

/// Abstraksi operasi baca/tulis remote agar SyncEngine dapat diuji secara deterministik.
abstract class SyncRemoteAdapter {
  bool get isReadyAndAuthenticated;

  Future<void> upsertRows(String table, List<Map<String, dynamic>> rows);

  Future<void> deleteById(String table, String id);

  Future<List<Map<String, dynamic>>> pullTable(
    String table, {
    String? updatedSinceIso,
    bool hasUpdatedAt = true,
  });

  Future<List<Map<String, dynamic>>> pullItemsForTransaksiIds(
    List<String> transaksiIds,
  );
}

class _SupabaseSyncRemoteAdapter implements SyncRemoteAdapter {
  static const int _pageSize = 500;
  static const int _itemBatchSize = 40;

  final SupabaseClient _client;

  _SupabaseSyncRemoteAdapter(this._client);

  @override
  bool get isReadyAndAuthenticated =>
      SupabaseConfig.isConfigured && _client.auth.currentSession != null;

  @override
  Future<void> upsertRows(String table, List<Map<String, dynamic>> rows) async {
    if (rows.isEmpty) return;
    await _client.from(table).upsert(rows);
  }

  @override
  Future<void> deleteById(String table, String id) async {
    await _client.from(table).delete().eq('id', id);
  }

  @override
  Future<List<Map<String, dynamic>>> pullTable(
    String table, {
    String? updatedSinceIso,
    bool hasUpdatedAt = true,
  }) async {
    final filterCol = (updatedSinceIso != null && updatedSinceIso.isNotEmpty)
        ? (hasUpdatedAt ? 'updated_at' : 'created_at')
        : null;
    try {
      return await _pullPaginated(
        table,
        filterCol: filterCol,
        updatedSinceIso: updatedSinceIso,
      );
    } on PostgrestException catch (e) {
      // Fallback aman apabila tabel pada DB lama belum memiliki kolom updated_at
      if (e.code == '42703' && filterCol == 'updated_at') {
        return _pullPaginated(
          table,
          filterCol: 'created_at',
          updatedSinceIso: updatedSinceIso,
        );
      }
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> _pullPaginated(
    String table, {
    String? filterCol,
    String? updatedSinceIso,
  }) async {
    final results = <Map<String, dynamic>>[];
    var offset = 0;

    while (true) {
      var query = _client.from(table).select();
      if (filterCol != null &&
          updatedSinceIso != null &&
          updatedSinceIso.isNotEmpty) {
        query = query.gte(filterCol, updatedSinceIso);
      }
      final res = await query
          .order('id', ascending: true)
          .range(offset, offset + _pageSize - 1);
      final page = List<Map<String, dynamic>>.from(res);
      results.addAll(page);
      if (page.length < _pageSize) break;
      offset += _pageSize;
    }

    return results;
  }

  @override
  Future<List<Map<String, dynamic>>> pullItemsForTransaksiIds(
    List<String> transaksiIds,
  ) async {
    if (transaksiIds.isEmpty) return const [];
    final results = <Map<String, dynamic>>[];
    // Bagi ID transaksi menjadi batch kecil agar panjang URL GET PostgREST
    // tidak melewati batas HTTP 400 pada proxy/gateway Supabase.
    for (final chunk in SyncEngine.chunkList(transaksiIds, _itemBatchSize)) {
      final res = await _client
          .from('transaksi_item')
          .select()
          .inFilter('transaksi_id', chunk);
      results.addAll(List<Map<String, dynamic>>.from(res));
    }
    return results;
  }
}

/// Sync Engine untuk mengelola sinkronisasi dua arah (Push + Pull) antara Drift SQLite dan Supabase.
class SyncEngine extends StateNotifier<SyncEngineState> {
  static const String lastPullPrefsKey = 'sync_last_pull_iso';

  final AppDatabase _db;
  final SupabaseClient? _supabase;
  final SyncRemoteAdapter? _customAdapter;
  Timer? _periodicTimer;

  SyncEngine(this._db, [this._supabase, this._customAdapter])
      : super(const SyncEngineState()) {
    refreshUnsyncedCount();
  }

  bool get isPeriodicTimerActive => _periodicTimer?.isActive ?? false;

  /// Menghitung ulang jumlah data lokal yang belum terkirim ke cloud
  Future<int> refreshUnsyncedCount() async {
    try {
      final count = await _db.getTotalUnsyncedCount();
      if (mounted) {
        state = state.copyWith(unsyncedCount: count);
      }
      return count;
    } catch (_) {
      return state.unsyncedCount;
    }
  }

  /// Memulai pengecekan periodik otomatis (default setiap 30 detik)
  void startPeriodicSync({Duration interval = const Duration(seconds: 30)}) {
    _periodicTimer?.cancel();
    _periodicTimer = Timer.periodic(interval, (_) => syncNow());
  }

  /// Menghentikan timer sinkronisasi
  void stopPeriodicSync() {
    _periodicTimer?.cancel();
    _periodicTimer = null;
  }

  /// Memecah list besar menjadi potongan berukuraan maks [chunkSize] untuk query aman.
  static List<List<T>> chunkList<T>(List<T> items, int chunkSize) {
    if (items.isEmpty || chunkSize <= 0) return const [];
    final chunks = <List<T>>[];
    for (var i = 0; i < items.length; i += chunkSize) {
      final end =
          (i + chunkSize > items.length) ? items.length : i + chunkSize;
      chunks.add(items.sublist(i, end));
    }
    return chunks;
  }

  static String _formatDateOnly(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  static DateTime _parseDate(dynamic raw, [DateTime? fallback]) {
    if (raw is DateTime) return raw;
    if (raw is String && raw.isNotEmpty) {
      return DateTime.tryParse(raw) ?? (fallback ?? DateTime.now());
    }
    return fallback ?? DateTime.now();
  }

  /// Payload transaksi header (kompatibel 100% dengan `public.transaksi`)
  static Map<String, dynamic> buildTransaksiPushPayload(
    LocalTransaksiData trx,
  ) {
    return {
      'id': trx.id,
      'kode_transaksi': trx.kodeTransaksi,
      'penjual_id': trx.penjualId,
      'tanggal_transaksi': _formatDateOnly(trx.tanggalTransaksi),
      'status': trx.status,
      'jenis_pembayaran': trx.jenisPembayaran,
      'catatan': trx.catatan,
      'alasan_pembatalan': trx.alasanPembatalan,
      if (trx.createdBy != null) 'created_by': trx.createdBy,
    };
  }

  /// Payload item transaksi — HANYA kolom input, TANPA kolom generated (`berat_bersih_kg`, `nilai_potongan_rp`, `subtotal`)
  /// dan seluruh angka dikirim sebagai String Decimal presisi penuh.
  static Map<String, dynamic> buildTransaksiItemPushPayload(
    LocalTransaksiItemData item,
  ) {
    return {
      'id': item.id,
      'transaksi_id': item.transaksiId,
      'jenis_buah_id': item.jenisBuahId,
      'harga_per_kg': item.hargaPerKg,
      'berat_kotor_kg': item.beratKotorKg,
      'persentase_potongan': item.persentasePotongan,
    };
  }

  /// Payload pengiriman pabrik — HANYA kolom input, TANPA 6 kolom generated Supabase.
  static Map<String, dynamic> buildPengirimanPushPayload(
    LocalPengirimanPabrikData row,
  ) {
    return {
      'id': row.id,
      'kode_pengiriman': row.kodePengiriman,
      'pabrik_id': row.pabrikId,
      'plat_nomor': row.platNomor,
      'nama_sopir': row.namaSopir,
      'tanggal_kirim': _formatDateOnly(row.tanggalKirim),
      'berat_dikirim_kg': row.beratDikirimKg,
      'berat_sampai_kg': row.beratSampaiKg,
      'berat_ditolak_kg': row.beratDitolakKg,
      'persentase_potongan_pabrik': row.persentasePotonganPabrik,
      'harga_jual_per_kg': row.hargaJualPerKg,
      'potongan_lainnya_rp': row.potonganLainnyaRp,
      'potongan_sortasi_per_kg': row.potonganSortasiPerKg,
      'status': row.status,
      'catatan': row.catatan,
      if (row.createdBy != null) 'created_by': row.createdBy,
    };
  }

  SyncRemoteAdapter? _resolveAdapter() {
    if (_customAdapter != null) return _customAdapter;
    SupabaseClient? client = _supabase;
    if (client == null) {
      try {
        if (SupabaseConfig.isConfigured && Supabase.instance.isInitialized) {
          client = Supabase.instance.client;
        }
      } catch (_) {
        client = null;
      }
    }
    if (client == null) return null;
    return _SupabaseSyncRemoteAdapter(client);
  }

  /// Eksekusi sinkronisasi dua arah (Push sesuai urutan FK, dilanjutkan Pull incremental)
  Future<void> syncNow() async {
    if (state.status == SyncStatus.syncing) return;

    final adapter = _resolveAdapter();
    final isReady = adapter != null && adapter.isReadyAndAuthenticated;

    if (!isReady) {
      final count = await refreshUnsyncedCount();
      if (!mounted) return;
      state = state.copyWith(
        status: SyncStatus.offline,
        errorMessage: SupabaseConfig.isConfigured
            ? 'Sinkronisasi dijeda: Akun belum terautentikasi di Supabase. Silakan login terlebih dahulu.'
            : 'Sinkronisasi dijeda: Mode Demo aktif. Data transaksi hanya tersimpan di database lokal.',
        isOnline: false,
        unsyncedCount: count,
      );
      return;
    }

    state = state.copyWith(status: SyncStatus.syncing, errorMessage: null);

    try {
      // =======================================================================
      // FASE 1: PUSH (Urutan ketat mengikuti ketergantungan Foreign Key)
      // =======================================================================
      await _pushMasterTables(adapter);
      await _pushTransaksi(adapter);
      await _pushPengirimanPabrik(adapter);
      await _pushPengeluaran(adapter);
      await _pushTopupSaldo(adapter);

      // =======================================================================
      // FASE 2: PULL (Tarik pembaruan dari Cloud dengan Last-Write-Wins)
      // =======================================================================
      await _pullFromCloud(adapter);

      final remaining = await _db.getTotalUnsyncedCount();
      if (!mounted) return;
      state = state.copyWith(
        status: SyncStatus.idle,
        isOnline: true,
        unsyncedCount: remaining,
        lastSyncTime: DateTime.now(),
        errorMessage: null,
      );
    } catch (e) {
      debugPrint('SyncEngine error: $e');
      final remaining = await _db.getTotalUnsyncedCount();
      if (!mounted) return;
      state = state.copyWith(
        status: SyncStatus.error,
        errorMessage: AppExceptionHelper.toUserFriendlyMessage(e),
        unsyncedCount: remaining,
      );
    }
  }

  Future<void> _pushMasterTables(SyncRemoteAdapter adapter) async {
    // 1. Jenis Buah (abaikan jika ditolak RLS untuk role kasir, lalu tandai synced)
    final unsyncedBuah = await _db.getUnsyncedJenisBuah();
    for (final jb in unsyncedBuah) {
      try {
        await adapter.upsertRows('jenis_buah', [
          {
            'id': jb.id,
            'kode': jb.kode,
            'nama': jb.nama,
            'is_active': jb.isActive,
          }
        ]);
        await _db.markJenisBuahSynced(jb.id);
      } on PostgrestException catch (e) {
        if (e.code == '42501') {
          await _db.markJenisBuahSynced(jb.id);
        } else {
          debugPrint('Push jenis_buah ${jb.id} gagal: $e');
        }
      } catch (e) {
        debugPrint('Push jenis_buah ${jb.id} gagal: $e');
      }
    }

    // 2. Jenis Pengeluaran
    final unsyncedJp = await _db.getUnsyncedJenisPengeluaran();
    for (final jp in unsyncedJp) {
      try {
        await adapter.upsertRows('jenis_pengeluaran', [
          {
            'id': jp.id,
            'nama': jp.nama,
            'is_active': jp.isActive,
          }
        ]);
        await _db.markJenisPengeluaranSynced(jp.id);
      } on PostgrestException catch (e) {
        if (e.code == '42501') {
          await _db.markJenisPengeluaranSynced(jp.id);
        } else {
          debugPrint('Push jenis_pengeluaran ${jp.id} gagal: $e');
        }
      } catch (e) {
        debugPrint('Push jenis_pengeluaran ${jp.id} gagal: $e');
      }
    }

    // 3. Penjual
    final unsyncedPenjual = await _db.getUnsyncedPenjual();
    for (final p in unsyncedPenjual) {
      try {
        await adapter.upsertRows('penjual', [
          {
            'id': p.id,
            'nama': p.nama,
            'no_telepon': p.noTelepon,
            'alamat': p.alamat,
            'catatan': p.catatan,
            'is_active': p.isActive,
            if (p.createdBy != null) 'created_by': p.createdBy,
          }
        ]);
        await _db.markPenjualSynced(p.id);
      } catch (e) {
        debugPrint('Push penjual ${p.id} gagal: $e');
      }
    }

    // 4. Pabrik
    final unsyncedPabrik = await _db.getUnsyncedPabrik();
    for (final pb in unsyncedPabrik) {
      try {
        await adapter.upsertRows('pabrik', [
          {
            'id': pb.id,
            'nama': pb.nama,
            'alamat': pb.alamat,
            'kontak': pb.kontak,
            'is_active': pb.isActive,
            if (pb.createdBy != null) 'created_by': pb.createdBy,
          }
        ]);
        await _db.markPabrikSynced(pb.id);
      } catch (e) {
        debugPrint('Push pabrik ${pb.id} gagal: $e');
      }
    }
  }

  Future<void> _pushTransaksi(SyncRemoteAdapter adapter) async {
    final unsyncedTrx = await _db.getUnsyncedTransaksi();
    for (final trx in unsyncedTrx) {
      final items = await _db.getItemsByTransaksiId(trx.id);
      try {
        await adapter.upsertRows('transaksi', [
          buildTransaksiPushPayload(trx),
        ]);
        if (items.isNotEmpty) {
          await adapter.upsertRows(
            'transaksi_item',
            items.map(buildTransaksiItemPushPayload).toList(),
          );
        }
        await _db.markTransaksiSynced(trx.id);
      } catch (e) {
        debugPrint('Push transaksi ${trx.id} gagal: $e');
      }
    }
  }

  Future<void> _pushPengirimanPabrik(SyncRemoteAdapter adapter) async {
    final unsynced = await _db.getUnsyncedPengirimanPabrik();
    for (final row in unsynced) {
      try {
        await adapter.upsertRows('pengiriman_pabrik', [
          buildPengirimanPushPayload(row),
        ]);
        await _db.markPengirimanPabrikSynced(row.id);
      } catch (e) {
        debugPrint('Push pengiriman_pabrik ${row.id} gagal: $e');
      }
    }
  }

  Future<void> _pushPengeluaran(SyncRemoteAdapter adapter) async {
    final unsynced = await _db.getUnsyncedPengeluaran();
    for (final row in unsynced) {
      try {
        if (row.deletedAt != null) {
          await adapter.deleteById('pengeluaran', row.id);
          await _db.hardDeleteLocalPengeluaran(row.id);
        } else {
          await adapter.upsertRows('pengeluaran', [
            {
              'id': row.id,
              'tanggal_pengeluaran': _formatDateOnly(row.tanggalPengeluaran),
              'jenis_pengeluaran_id': row.jenisPengeluaranId,
              'keterangan': row.keterangan,
              'nominal': row.nominal,
              'metode_pembayaran': row.metodePembayaran,
              if (row.createdBy != null) 'created_by': row.createdBy,
            }
          ]);
          await _db.markPengeluaranSynced(row.id);
        }
      } catch (e) {
        debugPrint('Push pengeluaran ${row.id} gagal: $e');
      }
    }
  }

  Future<void> _pushTopupSaldo(SyncRemoteAdapter adapter) async {
    final unsynced = await _db.getUnsyncedTopupSaldo();
    for (final row in unsynced) {
      try {
        if (row.deletedAt != null) {
          await adapter.deleteById('topup_saldo', row.id);
          await _db.hardDeleteLocalTopupSaldo(row.id);
        } else {
          await adapter.upsertRows('topup_saldo', [
            {
              'id': row.id,
              'tanggal': _formatDateOnly(row.tanggal),
              'nominal': row.nominal,
              'keterangan': row.keterangan,
              if (row.createdBy != null) 'created_by': row.createdBy,
            }
          ]);
          await _db.markTopupSaldoSynced(row.id);
        }
      } on PostgrestException catch (e) {
        if (e.code == '42501') {
          debugPrint('Skip push topup_saldo (bukan role admin).');
        } else {
          debugPrint('Push topup_saldo ${row.id} gagal: $e');
        }
      } catch (e) {
        debugPrint('Push topup_saldo ${row.id} gagal: $e');
      }
    }
  }

  Future<void> _pullFromCloud(SyncRemoteAdapter adapter) async {
    SharedPreferences? prefs;
    String? sinceIso;
    try {
      prefs = await SharedPreferences.getInstance();
      sinceIso = prefs.getString(lastPullPrefsKey);
    } catch (_) {}

    final pullStartedAtIso = DateTime.now().toUtc().toIso8601String();

    // 1. Jenis Buah (tabel kecil tanpa updated_at -> full pull)
    final cloudBuah = await adapter.pullTable('jenis_buah');
    for (final row in cloudBuah) {
      final id = (row['id'] as num).toInt();
      await _db.upsertLocalJenisBuah(
        LocalJenisBuahCompanion(
          id: Value(id),
          kode: Value((row['kode'] ?? '').toString()),
          nama: Value((row['nama'] ?? '').toString()),
          isActive: Value(row['is_active'] as bool? ?? true),
          isSynced: const Value(true),
        ),
      );
    }

    // 2. Jenis Pengeluaran (tabel kecil tanpa updated_at -> full pull)
    final cloudJp = await adapter.pullTable('jenis_pengeluaran');
    for (final row in cloudJp) {
      final id = (row['id'] as num).toInt();
      await _db.upsertLocalJenisPengeluaran(
        LocalJenisPengeluaranCompanion(
          id: Value(id),
          nama: Value((row['nama'] ?? '').toString()),
          isActive: Value(row['is_active'] as bool? ?? true),
          isSynced: const Value(true),
        ),
      );
    }

    // 3. Penjual (Last-Write-Wins berdasarkan updated_at)
    final cloudPenjual = await adapter.pullTable(
      'penjual',
      updatedSinceIso: sinceIso,
      hasUpdatedAt: true,
    );
    for (final row in cloudPenjual) {
      final id = row['id'].toString();
      final cloudUpdated = _parseDate(row['updated_at'] ?? row['created_at']);
      final existing = await _db.getLocalPenjualById(id);
      if (existing != null &&
          !existing.isSynced &&
          !cloudUpdated.isAfter(existing.localUpdatedAt)) {
        continue;
      }
      await _db.upsertLocalPenjual(
        LocalPenjualCompanion(
          id: Value(id),
          nama: Value((row['nama'] ?? '').toString()),
          noTelepon: Value(row['no_telepon'] as String?),
          alamat: Value(row['alamat'] as String?),
          catatan: Value(row['catatan'] as String?),
          isActive: Value(row['is_active'] as bool? ?? true),
          createdBy: Value(row['created_by'] as String?),
          createdAt: Value(_parseDate(row['created_at'], cloudUpdated)),
          updatedAt: Value(cloudUpdated),
          localUpdatedAt: Value(cloudUpdated),
          isSynced: const Value(true),
        ),
      );
    }

    // 4. Pabrik
    final cloudPabrik = await adapter.pullTable(
      'pabrik',
      updatedSinceIso: sinceIso,
      hasUpdatedAt: true,
    );
    for (final row in cloudPabrik) {
      final id = row['id'].toString();
      final cloudUpdated = _parseDate(row['updated_at'] ?? row['created_at']);
      final existing = await _db.getLocalPabrikById(id);
      if (existing != null &&
          !existing.isSynced &&
          !cloudUpdated.isAfter(existing.localUpdatedAt)) {
        continue;
      }
      await _db.upsertLocalPabrik(
        LocalPabrikCompanion(
          id: Value(id),
          nama: Value((row['nama'] ?? '').toString()),
          alamat: Value(row['alamat'] as String?),
          kontak: Value(row['kontak'] as String?),
          isActive: Value(row['is_active'] as bool? ?? true),
          createdBy: Value(row['created_by'] as String?),
          createdAt: Value(_parseDate(row['created_at'], cloudUpdated)),
          updatedAt: Value(cloudUpdated),
          localUpdatedAt: Value(cloudUpdated),
          isSynced: const Value(true),
        ),
      );
    }

    // 5. Transaksi & Transaksi Item
    final cloudTrx = await adapter.pullTable(
      'transaksi',
      updatedSinceIso: sinceIso,
      hasUpdatedAt: true,
    );
    final acceptedTrxIds = <String>[];
    for (final row in cloudTrx) {
      final id = row['id'].toString();
      final cloudUpdated = _parseDate(row['updated_at'] ?? row['created_at']);
      final existing = await _db.getLocalTransaksiById(id);
      if (existing != null &&
          !existing.isSynced &&
          !cloudUpdated.isAfter(existing.localUpdatedAt)) {
        continue;
      }
      await _db.upsertLocalTransaksi(
        LocalTransaksiCompanion(
          id: Value(id),
          kodeTransaksi: Value((row['kode_transaksi'] ?? '').toString()),
          penjualId: Value((row['penjual_id'] ?? '').toString()),
          tanggalTransaksi: Value(_parseDate(row['tanggal_transaksi'])),
          status: Value((row['status'] ?? 'selesai').toString()),
          jenisPembayaran:
              Value((row['jenis_pembayaran'] ?? 'tunai').toString()),
          catatan: Value(row['catatan'] as String?),
          alasanPembatalan: Value(row['alasan_pembatalan'] as String?),
          createdBy: Value(row['created_by'] as String?),
          createdAt: Value(_parseDate(row['created_at'], cloudUpdated)),
          updatedAt: Value(cloudUpdated),
          localUpdatedAt: Value(cloudUpdated),
          isSynced: const Value(true),
        ),
      );
      acceptedTrxIds.add(id);
    }

    if (acceptedTrxIds.isNotEmpty) {
      final cloudItems = await adapter.pullItemsForTransaksiIds(acceptedTrxIds);
      final grouped = <String, List<LocalTransaksiItemCompanion>>{};
      for (final it in cloudItems) {
        final trxId = it['transaksi_id'].toString();
        grouped.putIfAbsent(trxId, () => []).add(
              LocalTransaksiItemCompanion(
                id: Value(it['id'].toString()),
                transaksiId: Value(trxId),
                jenisBuahId: Value((it['jenis_buah_id'] as num).toInt()),
                hargaPerKg: Value((it['harga_per_kg'] ?? '0').toString()),
                beratKotorKg: Value(
                  (it['berat_kotor_kg'] ?? it['berat_kg'] ?? '0').toString(),
                ),
                persentasePotongan: Value(
                  (it['persentase_potongan'] ?? '0').toString(),
                ),
                beratBersihKg: Value(
                  (it['berat_bersih_kg'] ?? it['berat_kotor_kg'] ?? '0')
                      .toString(),
                ),
                nilaiPotonganRp: Value(
                  (it['nilai_potongan_rp'] ?? '0').toString(),
                ),
                subtotal: Value((it['subtotal'] ?? '0').toString()),
                createdAt: Value(_parseDate(it['created_at'])),
                isSynced: const Value(true),
              ),
            );
      }
      for (final entry in grouped.entries) {
        await _db.replaceItemsForTransaksi(entry.key, entry.value);
      }
    }

    // 6. Pengiriman Pabrik
    final cloudPengiriman = await adapter.pullTable(
      'pengiriman_pabrik',
      updatedSinceIso: sinceIso,
      hasUpdatedAt: true,
    );
    for (final row in cloudPengiriman) {
      final id = row['id'].toString();
      final cloudUpdated = _parseDate(row['updated_at'] ?? row['created_at']);
      final existing = await _db.getLocalPengirimanById(id);
      if (existing != null &&
          !existing.isSynced &&
          !cloudUpdated.isAfter(existing.localUpdatedAt)) {
        continue;
      }
      await _db.upsertLocalPengirimanPabrik(
        LocalPengirimanPabrikCompanion(
          id: Value(id),
          kodePengiriman: Value((row['kode_pengiriman'] ?? '').toString()),
          pabrikId: Value((row['pabrik_id'] ?? '').toString()),
          platNomor: Value((row['plat_nomor'] ?? '').toString()),
          namaSopir: Value((row['nama_sopir'] ?? '').toString()),
          tanggalKirim: Value(_parseDate(row['tanggal_kirim'])),
          beratDikirimKg: Value((row['berat_dikirim_kg'] ?? '0').toString()),
          beratSampaiKg: Value(row['berat_sampai_kg']?.toString()),
          beratDitolakKg: Value(row['berat_ditolak_kg']?.toString()),
          persentasePotonganPabrik:
              Value(row['persentase_potongan_pabrik']?.toString()),
          hargaJualPerKg: Value(row['harga_jual_per_kg']?.toString()),
          potonganLainnyaRp: Value(row['potongan_lainnya_rp']?.toString()),
          potonganSortasiPerKg:
              Value(row['potongan_sortasi_per_kg']?.toString()),
          beratDiterimaKg: Value(row['berat_diterima_kg']?.toString()),
          beratBersihKg: Value(row['berat_bersih_kg']?.toString()),
          susutBuahKg: Value(row['susut_buah_kg']?.toString()),
          nilaiPotonganRp: Value(row['nilai_potongan_rp']?.toString()),
          nilaiPotonganSortasiRp:
              Value(row['nilai_potongan_sortasi_rp']?.toString()),
          totalNilaiJual: Value(row['total_nilai_jual']?.toString()),
          status: Value((row['status'] ?? 'berangkat').toString()),
          catatan: Value(row['catatan'] as String?),
          createdBy: Value(row['created_by'] as String?),
          createdAt: Value(_parseDate(row['created_at'], cloudUpdated)),
          updatedAt: Value(cloudUpdated),
          localUpdatedAt: Value(cloudUpdated),
          isSynced: const Value(true),
        ),
      );
    }

    // 7. Pengeluaran Operasional
    final cloudPengeluaran = await adapter.pullTable(
      'pengeluaran',
      updatedSinceIso: sinceIso,
      hasUpdatedAt: true,
    );
    for (final row in cloudPengeluaran) {
      final id = row['id'].toString();
      final cloudUpdated = _parseDate(row['updated_at'] ?? row['created_at']);
      final existing = await _db.getLocalPengeluaranById(id);
      if (existing != null &&
          !existing.isSynced &&
          !cloudUpdated.isAfter(existing.localUpdatedAt)) {
        continue;
      }
      await _db.upsertLocalPengeluaran(
        LocalPengeluaranCompanion(
          id: Value(id),
          tanggalPengeluaran: Value(_parseDate(row['tanggal_pengeluaran'])),
          jenisPengeluaranId:
              Value((row['jenis_pengeluaran_id'] as num).toInt()),
          keterangan: Value(row['keterangan'] as String?),
          nominal: Value((row['nominal'] ?? '0').toString()),
          metodePembayaran:
              Value((row['metode_pembayaran'] ?? 'tunai').toString()),
          createdBy: Value(row['created_by'] as String?),
          createdAt: Value(_parseDate(row['created_at'], cloudUpdated)),
          updatedAt: Value(cloudUpdated),
          localUpdatedAt: Value(cloudUpdated),
          deletedAt: const Value(null),
          isSynced: const Value(true),
        ),
      );
    }

    // 8. Topup Saldo (hanya dapat dibaca oleh Admin karena RLS)
    try {
      final cloudTopup = await adapter.pullTable(
        'topup_saldo',
        updatedSinceIso: sinceIso,
        hasUpdatedAt: false,
      );
      for (final row in cloudTopup) {
        final id = row['id'].toString();
        final cloudCreated = _parseDate(row['created_at']);
        final existing = await _db.getLocalTopupSaldoById(id);
        if (existing != null && !existing.isSynced) {
          continue;
        }
        await _db.upsertLocalTopupSaldo(
          LocalTopupSaldoCompanion(
            id: Value(id),
            tanggal: Value(_parseDate(row['tanggal'])),
            nominal: Value((row['nominal'] ?? '0').toString()),
            keterangan: Value(row['keterangan'] as String?),
            createdBy: Value(row['created_by'] as String?),
            createdAt: Value(cloudCreated),
            localUpdatedAt: Value(cloudCreated),
            deletedAt: const Value(null),
            isSynced: const Value(true),
          ),
        );
      }
    } catch (_) {
      // Aman diabaikan jika user saat ini memiliki role 'kasir'
    }

    try {
      await prefs?.setString(lastPullPrefsKey, pullStartedAtIso);
    } catch (_) {}
  }

  @override
  void dispose() {
    stopPeriodicSync();
    super.dispose();
  }
}

/// Provider Riverpod untuk SyncEngine
final syncEngineProvider =
    StateNotifierProvider<SyncEngine, SyncEngineState>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final client = ref.watch(supabaseClientProvider);
  return SyncEngine(db, client);
});
