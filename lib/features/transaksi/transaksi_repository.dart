import 'dart:math';
import 'package:decimal/decimal.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/database/app_database.dart';
import '../../core/supabase_client.dart';
import '../../core/utils/app_exception_helper.dart';
import '../../models/jenis_buah.dart';
import '../../models/penjual.dart';
import '../../models/transaksi.dart';
import '../../models/transaksi_item.dart';
import '../../models/laporan_export_item.dart';
import '../../models/paginated_result.dart';

/// Draft item transaksi sebelum disimpan ke database (Bagian 10: Potongan per berat item)
class TransaksiItemDraft {
  final int jenisBuahId;
  final String jenisBuahNama;
  final Decimal hargaPerKg;
  final Decimal beratKotorKg;
  final Decimal persentasePotongan;

  TransaksiItemDraft({
    required this.jenisBuahId,
    required this.jenisBuahNama,
    required this.hargaPerKg,
    required this.beratKotorKg,
    Decimal? persentasePotongan,
  }) : persentasePotongan = persentasePotongan ?? Decimal.zero;

  // Compatibility getter
  Decimal get beratKg => beratKotorKg;

  /// Berat Bersih (kg) = round(berat_kotor * (1 - potongan% / 100), 2)
  Decimal get beratBersihKg {
    if (persentasePotongan <= Decimal.zero) return beratKotorKg;
    return (beratKotorKg *
            (Decimal.fromInt(100) - persentasePotongan) /
            Decimal.fromInt(100))
        .toDecimal(scaleOnInfinitePrecision: 2);
  }

  /// Nilai Potongan (Rp) = round(harga * berat_kotor * potongan% / 100, 2)
  Decimal get nilaiPotonganRp {
    if (persentasePotongan <= Decimal.zero) return Decimal.zero;
    return (hargaPerKg *
            beratKotorKg *
            persentasePotongan /
            Decimal.fromInt(100))
        .toDecimal(scaleOnInfinitePrecision: 2);
  }

  /// Subtotal (Rp) = harga_per_kg * berat_bersih_kg
  Decimal get subtotal => hargaPerKg * beratBersihKg;
}

/// Repository untuk mengelola transaksi jual beli sawit (tabel `public.transaksi` dan `public.transaksi_item`).
class TransaksiRepository {
  final SupabaseClient? _client;
  final AppDatabase? _db;

  static List<TransaksiRingkasan> get demoRingkasanList => _demoRingkasanList;
  static Map<String, Transaksi> get demoDetailMap => _demoDetailMap;

  // In-memory list transaksi untuk demo / testing (bersih tanpa data dummy)
  static final List<TransaksiRingkasan> _demoRingkasanList = [];

  static final Map<String, Transaksi> _demoDetailMap = {};

  static int _demoSequence = 1;

  static final Random _rng = _createRandom();
  static Random _createRandom() {
    try {
      return Random.secure();
    } catch (_) {
      return Random();
    }
  }

  static String _generateUuidV4() {
    final bytes = List<int>.generate(16, (_) => _rng.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    String hex(int b) => b.toRadixString(16).padLeft(2, '0');
    return '${hex(bytes[0])}${hex(bytes[1])}${hex(bytes[2])}${hex(bytes[3])}-'
        '${hex(bytes[4])}${hex(bytes[5])}-'
        '${hex(bytes[6])}${hex(bytes[7])}-'
        '${hex(bytes[8])}${hex(bytes[9])}-'
        '${hex(bytes[10])}${hex(bytes[11])}${hex(bytes[12])}${hex(bytes[13])}${hex(bytes[14])}${hex(bytes[15])}';
  }

  static String _fruitCodeForId(int jenisBuahId) {
    switch (jenisBuahId) {
      case 1:
        return 'TB';
      case 2:
        return 'TK';
      case 3:
        return 'BR';
      default:
        return 'TB';
    }
  }

  static String _fruitNameForId(int jenisBuahId) {
    switch (jenisBuahId) {
      case 1:
        return 'Tandan Besar';
      case 2:
        return 'Tandan Kecil';
      case 3:
        return 'Berondolan';
      default:
        return 'Tandan Besar';
    }
  }

  /// Metode pengisian data dummy untuk keperluan test suite
  static void seedDemoDataForTesting() {
    _demoRingkasanList.clear();
    _demoDetailMap.clear();
    _demoSequence = 3;

    final trx1 = TransaksiRingkasan(
      id: 'trx-demo-001',
      kodeTransaksi: 'TRX-20260904-0001',
      tanggalTransaksi: DateTime.now(),
      status: 'selesai',
      penjualId: 'p-001',
      namaPenjual: 'Haji Sukirman (Koperasi Sawit Makmur)',
      totalBeratKotorKg: Decimal.parse('1500.00'),
      totalBeratBersihKg: Decimal.parse('1500.00'),
      totalPotonganRp: Decimal.zero,
      totalNilai: Decimal.parse('3900000.00'),
      catatan: 'Armada Colt Diesel BM 8899 XX',
      createdBy: 'demo-user-id-12345',
      createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
    );

    final trx2 = TransaksiRingkasan(
      id: 'trx-demo-002',
      kodeTransaksi: 'TRX-20260903-0001',
      tanggalTransaksi: DateTime.now().subtract(const Duration(days: 1)),
      status: 'selesai',
      penjualId: 'p-002',
      namaPenjual: 'Pak Joko Sutrisno',
      totalBeratKotorKg: Decimal.parse('850.50'),
      totalBeratBersihKg: Decimal.parse('850.50'),
      totalPotonganRp: Decimal.zero,
      totalNilai: Decimal.parse('2126250.00'),
      catatan: 'Kebun KM 14',
      createdBy: 'demo-user-id-12345',
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
    );

    _demoRingkasanList.addAll([trx1, trx2]);

    _demoDetailMap['trx-demo-001'] = Transaksi(
      id: 'trx-demo-001',
      kodeTransaksi: 'TRX-20260904-0001',
      penjualId: 'p-001',
      tanggalTransaksi: DateTime.now(),
      status: 'selesai',
      catatan: 'Armada Colt Diesel BM 8899 XX',
      createdBy: 'demo-user-id-12345',
      createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
      updatedAt: DateTime.now().subtract(const Duration(minutes: 45)),
      penjual: Penjual(
        id: 'p-001',
        nama: 'Haji Sukirman (Koperasi Sawit Makmur)',
        noTelepon: '081234567890',
        alamat: 'Desa Sawit Makmur RT 02 / RW 01',
        catatan: 'Petani plasma kebun inti blok A',
        isActive: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      items: [
        TransaksiItem(
          id: 'item-001',
          transaksiId: 'trx-demo-001',
          jenisBuahId: 1,
          hargaPerKg: Decimal.parse('2500'),
          beratKotorKg: Decimal.parse('1000'),
          persentasePotongan: Decimal.parse('3.00'),
          beratBersihKg: Decimal.parse('970.00'),
          nilaiPotonganRp: Decimal.parse('75000.00'),
          subtotal: Decimal.parse('2425000.00'),
          createdAt: DateTime.now(),
          jenisBuah: const JenisBuah(id: 1, kode: 'TB', nama: 'Tandan Besar'),
        ),
        TransaksiItem(
          id: 'item-002',
          transaksiId: 'trx-demo-001',
          jenisBuahId: 3,
          hargaPerKg: Decimal.parse('2800'),
          beratKotorKg: Decimal.parse('500'),
          persentasePotongan: Decimal.zero,
          beratBersihKg: Decimal.parse('500'),
          nilaiPotonganRp: Decimal.zero,
          subtotal: Decimal.parse('1400000'),
          createdAt: DateTime.now(),
          jenisBuah: const JenisBuah(id: 3, kode: 'BR', nama: 'Berondolan'),
        ),
      ],
    );

    _demoDetailMap['trx-demo-002'] = Transaksi(
      id: 'trx-demo-002',
      kodeTransaksi: 'TRX-20260903-0001',
      penjualId: 'p-002',
      tanggalTransaksi: DateTime.now().subtract(const Duration(days: 1)),
      status: 'selesai',
      catatan: 'Kebun KM 14',
      createdBy: 'demo-user-id-12345',
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
      penjual: Penjual(
        id: 'p-002',
        nama: 'Pak Joko Sutrisno',
        noTelepon: '085298765432',
        alamat: 'Kebun Mandiri KM 14',
        catatan: 'Hasil panen TBS besar',
        isActive: true,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        updatedAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      items: [
        TransaksiItem(
          id: 'item-003',
          transaksiId: 'trx-demo-002',
          jenisBuahId: 1,
          hargaPerKg: Decimal.parse('2500'),
          beratKotorKg: Decimal.parse('850.50'),
          persentasePotongan: Decimal.zero,
          beratBersihKg: Decimal.parse('850.50'),
          nilaiPotonganRp: Decimal.zero,
          subtotal: Decimal.parse('2126250.00'),
          createdAt: DateTime.now(),
          jenisBuah: const JenisBuah(id: 1, kode: 'TB', nama: 'Tandan Besar'),
        ),
      ],
    );
  }

  static void clearDemoData() {
    _demoRingkasanList.clear();
    _demoDetailMap.clear();
    _demoSequence = 1;
  }

  TransaksiRepository([this._client, this._db]);

  bool get isDemoMode => !SupabaseConfig.isConfigured || _client == null;

  /// Simpan transaksi baru multi-item (Bagian 24: jenisPembayaran 'tunai' | 'non_tunai')
  Future<TransaksiRingkasan> createTransaksi({
    required String penjualId,
    required String namaPenjual,
    required DateTime tanggalTransaksi,
    String jenisPembayaran = 'tunai',
    String? catatan,
    String? createdBy,
    required List<TransaksiItemDraft> items,
  }) async {
    if (items.isEmpty) {
      throw Exception('Transaksi harus memiliki minimal 1 item jenis buah.');
    }

    final fruitIds = items.map((e) => e.jenisBuahId).toSet();
    if (fruitIds.length != items.length) {
      throw Exception('Jenis buah tidak boleh duplikat dalam satu transaksi.');
    }

    final tanggalStr = tanggalTransaksi.toIso8601String().split('T').first;
    final cleanCatatan =
        catatan?.trim().isEmpty == true ? null : catatan?.trim();

    final totalBeratKotor = items.fold<Decimal>(
      Decimal.zero,
      (sum, item) => sum + item.beratKotorKg,
    );
    final totalBeratBersih = items.fold<Decimal>(
      Decimal.zero,
      (sum, item) => sum + item.beratBersihKg,
    );
    final totalPotonganRp = items.fold<Decimal>(
      Decimal.zero,
      (sum, item) => sum + item.nilaiPotonganRp,
    );
    final totalNilai = items.fold<Decimal>(
      Decimal.zero,
      (sum, item) => sum + item.subtotal,
    );

    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 500));
      final dateCompact = tanggalStr.replaceAll('-', '');
      final seqNum = _demoSequence;
      final seqStr = seqNum.toString().padLeft(4, '0');
      final autoKodeTransaksi = 'TRX-$dateCompact-$seqStr';
      _demoSequence++;

      final now = DateTime.now();
      final newId = 'trx-demo-${now.millisecondsSinceEpoch}';

      final ringkasan = TransaksiRingkasan(
        id: newId,
        kodeTransaksi: autoKodeTransaksi,
        tanggalTransaksi: tanggalTransaksi,
        status: 'selesai',
        jenisPembayaran: jenisPembayaran,
        penjualId: penjualId,
        namaPenjual: namaPenjual,
        totalBeratKotorKg: totalBeratKotor,
        totalBeratBersihKg: totalBeratBersih,
        totalPotonganRp: totalPotonganRp,
        totalNilai: totalNilai,
        catatan: cleanCatatan,
        createdBy: createdBy ?? 'demo-user-id-12345',
        createdAt: now,
      );

      _demoRingkasanList.insert(0, ringkasan);

      // Simpan detail demo
      _demoDetailMap[newId] = Transaksi(
        id: newId,
        kodeTransaksi: autoKodeTransaksi,
        penjualId: penjualId,
        tanggalTransaksi: tanggalTransaksi,
        status: 'selesai',
        jenisPembayaran: jenisPembayaran,
        catatan: cleanCatatan,
        totalNilai: totalNilai,
        createdBy: createdBy ?? 'demo-user-id-12345',
        createdAt: now,
        updatedAt: now,
        penjual: Penjual(
          id: penjualId,
          nama: namaPenjual,
          createdAt: now,
          updatedAt: now,
        ),
        items: items.map((it) {
          return TransaksiItem(
            id: 'item-${now.millisecondsSinceEpoch}-${it.jenisBuahId}',
            transaksiId: newId,
            jenisBuahId: it.jenisBuahId,
            hargaPerKg: it.hargaPerKg,
            beratKotorKg: it.beratKotorKg,
            persentasePotongan: it.persentasePotongan,
            beratBersihKg: it.beratBersihKg,
            nilaiPotonganRp: it.nilaiPotonganRp,
            subtotal: it.subtotal,
            createdAt: now,
            jenisBuah: JenisBuah(
              id: it.jenisBuahId,
              kode: _fruitCodeForId(it.jenisBuahId),
              nama: it.jenisBuahNama.trim().isNotEmpty
                  ? it.jenisBuahNama
                  : _fruitNameForId(it.jenisBuahId),
            ),
          );
        }).toList(),
      );

      if (_db != null) {
        try {
          await _db.upsertLocalTransaksi(
            LocalTransaksiCompanion(
              id: Value(newId),
              kodeTransaksi: Value(autoKodeTransaksi),
              penjualId: Value(penjualId),
              tanggalTransaksi: Value(tanggalTransaksi),
              status: const Value('selesai'),
              jenisPembayaran: Value(jenisPembayaran),
              catatan: Value(cleanCatatan),
              createdBy: Value(createdBy ?? 'demo-user-id-12345'),
              createdAt: Value(now),
              updatedAt: Value(now),
              isSynced: const Value(false),
              localUpdatedAt: Value(now),
            ),
          );

          final localItems = items.map((it) {
            return LocalTransaksiItemCompanion(
              id: Value('item-${now.millisecondsSinceEpoch}-${it.jenisBuahId}'),
              transaksiId: Value(newId),
              jenisBuahId: Value(it.jenisBuahId),
              hargaPerKg: Value(it.hargaPerKg.toString()),
              beratKotorKg: Value(it.beratKotorKg.toString()),
              persentasePotongan: Value(it.persentasePotongan.toString()),
              beratBersihKg: Value(it.beratBersihKg.toString()),
              nilaiPotonganRp: Value(it.nilaiPotonganRp.toString()),
              subtotal: Value(it.subtotal.toString()),
              createdAt: Value(now),
              isSynced: const Value(false),
              localUpdatedAt: Value(now),
            );
          }).toList();

          await _db.replaceItemsForTransaksi(newId, localItems);
        } catch (_) {}
      }

      return ringkasan;
    }

    // Cloud Mode — Local-First Write-Through & Offline Fallback
    final now = DateTime.now();
    final localId = _generateUuidV4();
    final dateCompact = tanggalStr.replaceAll('-', '');
    final localKode =
        'TRX-$dateCompact-${localId.substring(0, 6).toUpperCase()}';
    final itemIdMap = <int, String>{
      for (final it in items) it.jenisBuahId: _generateUuidV4(),
    };

    if (_db != null) {
      try {
        final existingPenjual = await _db.getLocalPenjualById(penjualId);
        if (existingPenjual == null) {
          await _db.upsertLocalPenjual(
            LocalPenjualCompanion(
              id: Value(penjualId),
              nama: Value(namaPenjual),
              isActive: const Value(true),
              createdAt: Value(now),
              updatedAt: Value(now),
              isSynced: const Value(true),
              localUpdatedAt: Value(now),
            ),
          );
        }

        await _db.upsertLocalTransaksi(
          LocalTransaksiCompanion(
            id: Value(localId),
            kodeTransaksi: Value(localKode),
            penjualId: Value(penjualId),
            tanggalTransaksi: Value(tanggalTransaksi),
            status: const Value('selesai'),
            jenisPembayaran: Value(jenisPembayaran),
            catatan: Value(cleanCatatan),
            createdBy: Value(createdBy),
            createdAt: Value(now),
            updatedAt: Value(now),
            isSynced: const Value(false),
            localUpdatedAt: Value(now),
          ),
        );

        final localItems = items.map((it) {
          return LocalTransaksiItemCompanion(
            id: Value(itemIdMap[it.jenisBuahId]!),
            transaksiId: Value(localId),
            jenisBuahId: Value(it.jenisBuahId),
            hargaPerKg: Value(it.hargaPerKg.toString()),
            beratKotorKg: Value(it.beratKotorKg.toString()),
            persentasePotongan: Value(it.persentasePotongan.toString()),
            beratBersihKg: Value(it.beratBersihKg.toString()),
            nilaiPotonganRp: Value(it.nilaiPotonganRp.toString()),
            subtotal: Value(it.subtotal.toString()),
            createdAt: Value(now),
            isSynced: const Value(false),
            localUpdatedAt: Value(now),
          );
        }).toList();

        await _db.replaceItemsForTransaksi(localId, localItems);
      } catch (_) {}
    }

    try {
      // 1. Insert header transaksi
      final headerInsert = <String, dynamic>{
        'id': localId,
        'penjual_id': penjualId,
        'tanggal_transaksi': tanggalStr,
        'status': 'selesai',
        'jenis_pembayaran': jenisPembayaran,
        'catatan': cleanCatatan,
        'created_by': ?createdBy,
      };

      final headerResponse = await _client!
          .from('transaksi')
          .insert(headerInsert)
          .select('id, kode_transaksi, created_at')
          .single();

      final transaksiId = headerResponse['id'] as String;
      final autoKodeTransaksi = headerResponse['kode_transaksi'] as String;
      final createdAtCloud =
          DateTime.tryParse(headerResponse['created_at']?.toString() ?? '') ??
              now;

      // 2. Insert items tanpa kolom generated dan menggunakan String decimal
      final itemsInsert = items.map((item) {
        return {
          'id': itemIdMap[item.jenisBuahId]!,
          'transaksi_id': transaksiId,
          'jenis_buah_id': item.jenisBuahId,
          'harga_per_kg': item.hargaPerKg.toString(),
          'berat_kotor_kg': item.beratKotorKg.toString(),
          'persentase_potongan': item.persentasePotongan.toString(),
        };
      }).toList();

      try {
        await _client.from('transaksi_item').insert(itemsInsert);
      } catch (itemErr) {
        if (itemErr.toString().contains('berat_kotor_kg') ||
            itemErr.toString().contains('persentase_potongan')) {
          final fallbackItems = items.map((item) {
            return {
              'id': itemIdMap[item.jenisBuahId]!,
              'transaksi_id': transaksiId,
              'jenis_buah_id': item.jenisBuahId,
              'harga_per_kg': item.hargaPerKg.toString(),
              'berat_kg': item.beratKotorKg.toString(),
            };
          }).toList();
          await _client.from('transaksi_item').insert(fallbackItems);
        } else {
          rethrow;
        }
      }

      // Tandai data lokal tersinkronisasi dengan kode_transaksi resmi dari DB
      if (_db != null) {
        try {
          if (transaksiId != localId) {
            await (_db.delete(_db.localTransaksiItem)
                  ..where((t) => t.transaksiId.equals(localId)))
                .go();
            await (_db.delete(_db.localTransaksi)
                  ..where((t) => t.id.equals(localId)))
                .go();
          }
          await _db.upsertLocalTransaksi(
            LocalTransaksiCompanion(
              id: Value(transaksiId),
              kodeTransaksi: Value(autoKodeTransaksi),
              penjualId: Value(penjualId),
              tanggalTransaksi: Value(tanggalTransaksi),
              status: const Value('selesai'),
              jenisPembayaran: Value(jenisPembayaran),
              catatan: Value(cleanCatatan),
              createdBy: Value(createdBy),
              createdAt: Value(createdAtCloud),
              updatedAt: Value(createdAtCloud),
              isSynced: const Value(true),
              localUpdatedAt: Value(now),
            ),
          );
          if (transaksiId != localId) {
            final syncedItems = items.map((it) {
              return LocalTransaksiItemCompanion(
                id: Value(itemIdMap[it.jenisBuahId]!),
                transaksiId: Value(transaksiId),
                jenisBuahId: Value(it.jenisBuahId),
                hargaPerKg: Value(it.hargaPerKg.toString()),
                beratKotorKg: Value(it.beratKotorKg.toString()),
                persentasePotongan: Value(it.persentasePotongan.toString()),
                beratBersihKg: Value(it.beratBersihKg.toString()),
                nilaiPotonganRp: Value(it.nilaiPotonganRp.toString()),
                subtotal: Value(it.subtotal.toString()),
                createdAt: Value(createdAtCloud),
                isSynced: const Value(true),
                localUpdatedAt: Value(now),
              );
            }).toList();
            await _db.replaceItemsForTransaksi(transaksiId, syncedItems);
          } else {
            await _db.markTransaksiSynced(transaksiId);
          }
        } catch (_) {}
      }

      // 3. Ambil data ringkasan teragregasi dari view DB
      final ringkasanResponse = await _client
          .from('v_transaksi_ringkasan')
          .select()
          .eq('id', transaksiId)
          .maybeSingle();

      if (ringkasanResponse != null) {
        return TransaksiRingkasan.fromJson(ringkasanResponse);
      }

      return TransaksiRingkasan(
        id: transaksiId,
        kodeTransaksi: autoKodeTransaksi,
        tanggalTransaksi: tanggalTransaksi,
        status: 'selesai',
        jenisPembayaran: jenisPembayaran,
        penjualId: penjualId,
        namaPenjual: namaPenjual,
        totalBeratKotorKg: totalBeratKotor,
        totalBeratBersihKg: totalBeratBersih,
        totalPotonganRp: totalPotonganRp,
        totalNilai: totalNilai,
        catatan: cleanCatatan,
        createdBy: createdBy,
        createdAt: createdAtCloud,
      );
    } catch (e) {
      if (_db != null && e is! PostgrestException && e is! AuthException) {
        // Offline fallback: data tetap aman di Drift dengan isSynced = false
        return TransaksiRingkasan(
          id: localId,
          kodeTransaksi: localKode,
          tanggalTransaksi: tanggalTransaksi,
          status: 'selesai',
          jenisPembayaran: jenisPembayaran,
          penjualId: penjualId,
          namaPenjual: namaPenjual,
          totalBeratKotorKg: totalBeratKotor,
          totalBeratBersihKg: totalBeratBersih,
          totalPotonganRp: totalPotonganRp,
          totalNilai: totalNilai,
          catatan: cleanCatatan,
          createdBy: createdBy,
          createdAt: now,
        );
      }

      if (_db != null) {
        try {
          await (_db.delete(_db.localTransaksiItem)
                ..where((t) => t.transaksiId.equals(localId)))
              .go();
          await (_db.delete(_db.localTransaksi)
                ..where((t) => t.id.equals(localId)))
              .go();
        } catch (_) {}
      }

      throw Exception(
        'Gagal menyimpan transaksi: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  List<TransaksiRingkasan> _filterRingkasanItems(
    List<TransaksiRingkasan> source, {
    DateTime? startDate,
    DateTime? endDate,
    String? penjualId,
    String? status,
    String? jenisPembayaran,
  }) {
    return source.where((item) {
      if (status != null && status.isNotEmpty && status != 'semua') {
        if (item.status != status) return false;
      }
      if (jenisPembayaran != null &&
          jenisPembayaran.isNotEmpty &&
          jenisPembayaran != 'semua') {
        if (item.jenisPembayaran != jenisPembayaran) return false;
      }
      if (penjualId != null && penjualId.isNotEmpty) {
        if (item.penjualId != penjualId) return false;
      }
      if (startDate != null) {
        final itemDate = DateTime(
          item.tanggalTransaksi.year,
          item.tanggalTransaksi.month,
          item.tanggalTransaksi.day,
        );
        final filterStart = DateTime(
          startDate.year,
          startDate.month,
          startDate.day,
        );
        if (itemDate.isBefore(filterStart)) return false;
      }
      if (endDate != null) {
        final itemDate = DateTime(
          item.tanggalTransaksi.year,
          item.tanggalTransaksi.month,
          item.tanggalTransaksi.day,
        );
        final filterEnd = DateTime(
          endDate.year,
          endDate.month,
          endDate.day,
        );
        if (itemDate.isAfter(filterEnd)) return false;
      }
      return true;
    }).toList();
  }

  /// Mengambil daftar riwayat ringkasan transaksi langsung dari view `v_transaksi_ringkasan`
  /// Mendukung filter rentang tanggal, penjual, status transaksi, dan jenis pembayaran.
  Future<List<TransaksiRingkasan>> getFilteredRingkasanList({
    DateTime? startDate,
    DateTime? endDate,
    String? penjualId,
    String? status,
    String? jenisPembayaran,
  }) async {
    if (isDemoMode) {
      if (_db != null && _demoRingkasanList.isEmpty) {
        try {
          await _loadDemoFromDatabase();
        } catch (_) {}
      }
      await Future.delayed(const Duration(milliseconds: 150));
      return _filterRingkasanItems(
        _demoRingkasanList,
        startDate: startDate,
        endDate: endDate,
        penjualId: penjualId,
        status: status,
        jenisPembayaran: jenisPembayaran,
      );
    }

    try {
      var query = _client!.from('v_transaksi_ringkasan').select();

      if (status != null && status.isNotEmpty && status != 'semua') {
        query = query.eq('status', status);
      }
      if (jenisPembayaran != null &&
          jenisPembayaran.isNotEmpty &&
          jenisPembayaran != 'semua') {
        query = query.eq('jenis_pembayaran', jenisPembayaran);
      }
      if (penjualId != null && penjualId.isNotEmpty) {
        query = query.eq('penjual_id', penjualId);
      }
      if (startDate != null) {
        final startStr = startDate.toIso8601String().split('T').first;
        query = query.gte('tanggal_transaksi', startStr);
      }
      if (endDate != null) {
        final endStr = endDate.toIso8601String().split('T').first;
        query = query.lte('tanggal_transaksi', endStr);
      }

      final response = await query
          .order('tanggal_transaksi', ascending: false)
          .order('created_at', ascending: false);

      final list = (response as List<dynamic>)
          .map((json) =>
              TransaksiRingkasan.fromJson(json as Map<String, dynamic>))
          .toList();

      await _cacheRingkasanListToDrift(list);

      return list;
    } catch (e) {
      if (_db != null && e is! AuthException) {
        try {
          return await _getFilteredRingkasanFromDrift(
            startDate: startDate,
            endDate: endDate,
            penjualId: penjualId,
            status: status,
            jenisPembayaran: jenisPembayaran,
          );
        } catch (_) {}
      }
      if (_demoRingkasanList.isNotEmpty && e is! AuthException) {
        return _filterRingkasanItems(
          _demoRingkasanList,
          startDate: startDate,
          endDate: endDate,
          penjualId: penjualId,
          status: status,
          jenisPembayaran: jenisPembayaran,
        );
      }
      throw Exception(
        'Gagal memuat riwayat transaksi: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  /// Alias paginasi transaksi
  Future<PaginatedResult<TransaksiRingkasan>> getTransaksiPaginated({
    int page = 1,
    int pageSize = 20,
    DateTime? startDate,
    DateTime? endDate,
    String? penjualId,
    String? status,
    String? jenisPembayaran,
  }) {
    return getFilteredRingkasanPaginated(
      page: page,
      pageSize: pageSize,
      startDate: startDate,
      endDate: endDate,
      penjualId: penjualId,
      status: status,
      jenisPembayaran: jenisPembayaran,
    );
  }

  /// Mengambil riwayat ringkasan transaksi dengan paginasi server-side (.range)
  Future<PaginatedResult<TransaksiRingkasan>> getFilteredRingkasanPaginated({
    int page = 1,
    int pageSize = 20,
    DateTime? startDate,
    DateTime? endDate,
    String? penjualId,
    String? status,
    String? jenisPembayaran,
  }) async {
    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 200));
      final allFiltered = await getFilteredRingkasanList(
        startDate: startDate,
        endDate: endDate,
        penjualId: penjualId,
        status: status,
        jenisPembayaran: jenisPembayaran,
      );
      return _paginateList(allFiltered, page: page, pageSize: pageSize);
    }

    try {
      var query = _client!.from('v_transaksi_ringkasan').select();

      if (status != null && status.isNotEmpty && status != 'semua') {
        query = query.eq('status', status);
      }
      if (jenisPembayaran != null &&
          jenisPembayaran.isNotEmpty &&
          jenisPembayaran != 'semua') {
        query = query.eq('jenis_pembayaran', jenisPembayaran);
      }
      if (penjualId != null && penjualId.isNotEmpty) {
        query = query.eq('penjual_id', penjualId);
      }
      if (startDate != null) {
        final startStr = startDate.toIso8601String().split('T').first;
        query = query.gte('tanggal_transaksi', startStr);
      }
      if (endDate != null) {
        final endStr = endDate.toIso8601String().split('T').first;
        query = query.lte('tanggal_transaksi', endStr);
      }

      // Ambil total count sesuai filter
      var countQuery = _client.from('v_transaksi_ringkasan').select('id');
      if (status != null && status.isNotEmpty && status != 'semua') {
        countQuery = countQuery.eq('status', status);
      }
      if (jenisPembayaran != null &&
          jenisPembayaran.isNotEmpty &&
          jenisPembayaran != 'semua') {
        countQuery = countQuery.eq('jenis_pembayaran', jenisPembayaran);
      }
      if (penjualId != null && penjualId.isNotEmpty) {
        countQuery = countQuery.eq('penjual_id', penjualId);
      }
      if (startDate != null) {
        final startStr = startDate.toIso8601String().split('T').first;
        countQuery = countQuery.gte('tanggal_transaksi', startStr);
      }
      if (endDate != null) {
        final endStr = endDate.toIso8601String().split('T').first;
        countQuery = countQuery.lte('tanggal_transaksi', endStr);
      }

      final countResponse = await countQuery;
      final totalCount = (countResponse as List).length;

      final from = (page - 1) * pageSize;
      final to = from + pageSize - 1;

      final response = await query
          .order('tanggal_transaksi', ascending: false)
          .order('created_at', ascending: false)
          .range(from, to);

      final list = (response as List<dynamic>)
          .map((json) =>
              TransaksiRingkasan.fromJson(json as Map<String, dynamic>))
          .toList();

      await _cacheRingkasanListToDrift(list);

      return PaginatedResult(
        items: list,
        totalCount: totalCount,
        page: page,
        pageSize: pageSize,
      );
    } catch (e) {
      if (_db != null && e is! AuthException) {
        try {
          final offlineList = await _getFilteredRingkasanFromDrift(
            startDate: startDate,
            endDate: endDate,
            penjualId: penjualId,
            status: status,
            jenisPembayaran: jenisPembayaran,
          );
          return _paginateList(offlineList, page: page, pageSize: pageSize);
        } catch (_) {}
      }
      if (_demoRingkasanList.isNotEmpty && e is! AuthException) {
        final fallback = _filterRingkasanItems(
          _demoRingkasanList,
          startDate: startDate,
          endDate: endDate,
          penjualId: penjualId,
          status: status,
          jenisPembayaran: jenisPembayaran,
        );
        return _paginateList(fallback, page: page, pageSize: pageSize);
      }
      throw Exception(
        'Gagal memuat riwayat transaksi: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  PaginatedResult<TransaksiRingkasan> _paginateList(
    List<TransaksiRingkasan> allFiltered, {
    required int page,
    required int pageSize,
  }) {
    final totalCount = allFiltered.length;
    final fromIndex = (page - 1) * pageSize;
    if (fromIndex >= totalCount) {
      return PaginatedResult(
        items: [],
        totalCount: totalCount,
        page: page,
        pageSize: pageSize,
      );
    }
    final toIndex =
        (fromIndex + pageSize) > totalCount ? totalCount : (fromIndex + pageSize);
    final pagedItems = allFiltered.sublist(fromIndex, toIndex);
    return PaginatedResult(
      items: pagedItems,
      totalCount: totalCount,
      page: page,
      pageSize: pageSize,
    );
  }

  /// Mengambil detail lengkap transaksi (beserta seluruh baris jenis buah dan penjual)
  Future<Transaksi> getTransaksiDetail(String transaksiId) async {
    if (isDemoMode) {
      if (_db != null && _demoDetailMap.isEmpty) {
        try {
          await _loadDemoFromDatabase();
        } catch (_) {}
      }
      await Future.delayed(const Duration(milliseconds: 300));
      // Cari berdasar ID atau Kode Transaksi
      if (_demoDetailMap.containsKey(transaksiId)) {
        return _demoDetailMap[transaksiId]!;
      }
      for (final trx in _demoDetailMap.values) {
        if (trx.kodeTransaksi == transaksiId) {
          return trx;
        }
      }
      if (_db != null) {
        final localTrx = await _getTransaksiDetailFromDrift(transaksiId);
        if (localTrx != null) return localTrx;
      }
      throw Exception('Transaksi dengan ID "$transaksiId" tidak ditemukan.');
    }

    try {
      Map<String, dynamic> response;
      try {
        response = await _client!
            .from('transaksi')
            .select('''
              id,
              kode_transaksi,
              penjual_id,
              tanggal_transaksi,
              status,
              jenis_pembayaran,
              catatan,
              alasan_pembatalan,
              created_by,
              created_at,
              updated_at,
              penjual:penjual_id (
                id,
                nama,
                no_telepon,
                alamat,
                catatan,
                is_active,
                created_at,
                updated_at
              ),
              transaksi_item (
                id,
                transaksi_id,
                jenis_buah_id,
                harga_per_kg,
                berat_kotor_kg,
                persentase_potongan,
                berat_bersih_kg,
                nilai_potongan_rp,
                subtotal,
                created_at,
                jenis_buah:jenis_buah_id (
                  id,
                  kode,
                  nama
                )
              )
            ''')
            .or('id.eq.$transaksiId,kode_transaksi.eq.$transaksiId')
            .single();
      } catch (queryErr) {
        if (queryErr.toString().contains('alasan_pembatalan')) {
          response = await _client!
              .from('transaksi')
              .select('''
                id,
                kode_transaksi,
                penjual_id,
                tanggal_transaksi,
                status,
                jenis_pembayaran,
                catatan,
                created_by,
                created_at,
                updated_at,
                penjual:penjual_id (
                  id,
                  nama,
                  no_telepon,
                  alamat,
                  catatan,
                  is_active,
                  created_at,
                  updated_at
                ),
                transaksi_item (
                  id,
                  transaksi_id,
                  jenis_buah_id,
                  harga_per_kg,
                  berat_kotor_kg,
                  persentase_potongan,
                  berat_bersih_kg,
                  nilai_potongan_rp,
                  subtotal,
                  created_at,
                  jenis_buah:jenis_buah_id (
                    id,
                    kode,
                    nama
                  )
                )
              ''')
              .or('id.eq.$transaksiId,kode_transaksi.eq.$transaksiId')
              .single();
        } else {
          rethrow;
        }
      }

      final trx = Transaksi.fromJson(response);
      await _cacheTransaksiDetailToDrift(trx);
      return trx;
    } catch (e) {
      if (_db != null && e is! AuthException) {
        try {
          final localTrx = await _getTransaksiDetailFromDrift(transaksiId);
          if (localTrx != null) return localTrx;
        } catch (_) {}
      }
      if (_demoDetailMap.containsKey(transaksiId)) {
        return _demoDetailMap[transaksiId]!;
      }
      for (final trx in _demoDetailMap.values) {
        if (trx.kodeTransaksi == transaksiId) {
          return trx;
        }
      }
      throw Exception(
        'Gagal memuat detail transaksi: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  /// Pembatalan transaksi (soft-delete): Mengubah status menjadi 'dibatalkan' disertai alasan.
  Future<void> cancelTransaksi(
    String transaksiId,
    String alasan,
  ) async {
    final cleanAlasan = alasan.trim();
    if (cleanAlasan.isEmpty) {
      throw Exception('Alasan pembatalan transaksi wajib diisi.');
    }

    final now = DateTime.now();

    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 400));
      final rIndex = _demoRingkasanList.indexWhere(
        (t) => t.id == transaksiId || t.kodeTransaksi == transaksiId,
      );
      if (rIndex != -1) {
        final current = _demoRingkasanList[rIndex];
        final currentCatatan = current.catatan ?? '';
        final newCatatan = currentCatatan.isEmpty
            ? '[Dibatalkan: $cleanAlasan]'
            : '$currentCatatan [Dibatalkan: $cleanAlasan]';

        _demoRingkasanList[rIndex] = TransaksiRingkasan(
          id: current.id,
          kodeTransaksi: current.kodeTransaksi,
          tanggalTransaksi: current.tanggalTransaksi,
          status: 'dibatalkan',
          jenisPembayaran: current.jenisPembayaran,
          penjualId: current.penjualId,
          namaPenjual: current.namaPenjual,
          totalBeratKotorKg: current.totalBeratKotorKg,
          totalBeratBersihKg: current.totalBeratBersihKg,
          totalPotonganRp: current.totalPotonganRp,
          totalNilai: current.totalNilai,
          catatan: newCatatan,
          alasanPembatalan: cleanAlasan,
          createdBy: current.createdBy,
          createdAt: current.createdAt,
          updatedAt: now,
        );
      }

      var targetKey =
          _demoDetailMap.containsKey(transaksiId) ? transaksiId : null;
      if (targetKey == null) {
        for (final entry in _demoDetailMap.entries) {
          if (entry.value.kodeTransaksi == transaksiId) {
            targetKey = entry.key;
            break;
          }
        }
      }

      if (targetKey != null) {
        final detail = _demoDetailMap[targetKey]!;
        final currentCatatan = detail.catatan ?? '';
        final newCatatan = currentCatatan.isEmpty
            ? '[Dibatalkan: $cleanAlasan]'
            : '$currentCatatan [Dibatalkan: $cleanAlasan]';

        _demoDetailMap[targetKey] = detail.copyWith(
          status: 'dibatalkan',
          catatan: newCatatan,
          alasanPembatalan: cleanAlasan,
          updatedAt: now,
        );
      }

      if (_db != null) {
        try {
          await (_db.update(_db.localTransaksi)
                ..where((t) =>
                    t.id.equals(transaksiId) |
                    t.kodeTransaksi.equals(transaksiId)))
              .write(
            LocalTransaksiCompanion(
              status: const Value('dibatalkan'),
              alasanPembatalan: Value(cleanAlasan),
              updatedAt: Value(now),
              localUpdatedAt: Value(now),
              isSynced: const Value(false),
            ),
          );
        } catch (_) {}
      }

      return;
    }

    // Cloud Mode — Local-First Update & Write-Through tanpa menimpa catatan asli
    if (_db != null) {
      try {
        await (_db.update(_db.localTransaksi)
              ..where((t) =>
                  t.id.equals(transaksiId) |
                  t.kodeTransaksi.equals(transaksiId)))
            .write(
          LocalTransaksiCompanion(
            status: const Value('dibatalkan'),
            alasanPembatalan: Value(cleanAlasan),
            updatedAt: Value(now),
            localUpdatedAt: Value(now),
            isSynced: const Value(false),
          ),
        );
      } catch (_) {}
    }

    try {
      await _client!
          .from('transaksi')
          .update({
            'status': 'dibatalkan',
            'alasan_pembatalan': cleanAlasan,
            'updated_at': now.toIso8601String(),
          })
          .or('id.eq.$transaksiId,kode_transaksi.eq.$transaksiId');

      if (_db != null) {
        try {
          await (_db.update(_db.localTransaksi)
                ..where((t) =>
                    t.id.equals(transaksiId) |
                    t.kodeTransaksi.equals(transaksiId)))
              .write(
            const LocalTransaksiCompanion(isSynced: Value(true)),
          );
        } catch (_) {}
      }
    } catch (e) {
      if (_db != null && e is! PostgrestException && e is! AuthException) {
        // Offline: perubahan status pembatalan tersimpan di Drift (isSynced = false)
        return;
      }
      throw Exception(
        'Gagal membatalkan transaksi: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  /// Mengambil data laporan pembelian detail per jenis buah per transaksi (FR-7.2, FR-7.6, Tugas Bagian 14)
  /// Mengambil langsung dari tabel `transaksi_item` dengan join `transaksi` dan `jenis_buah`.
  Future<List<LaporanPembelianItem>> getLaporanPembelianItems({
    DateTime? startDate,
    DateTime? endDate,
    String? penjualId,
    String status = 'semua',
    String? jenisPembayaran,
  }) async {
    // 1. Fallback demo HANYA aktif jika memang tidak ada koneksi/kredensial Supabase (isDemoMode)
    if (isDemoMode) {
      if (_db != null && _demoDetailMap.isEmpty) {
        try {
          await _loadDemoFromDatabase();
        } catch (_) {}
      }
      await Future.delayed(const Duration(milliseconds: 100));
      return _getDemoLaporanPembelianItems(
        startDate: startDate,
        endDate: endDate,
        penjualId: penjualId,
        status: status,
        jenisPembayaran: jenisPembayaran,
      );
    }

    // 2. Query langsung ke database Supabase production
    try {
      var query = _client!.from('transaksi_item').select('''
        id,
        transaksi_id,
        jenis_buah_id,
        berat_kotor_kg,
        persentase_potongan,
        berat_bersih_kg,
        harga_per_kg,
        subtotal,
        nilai_potongan_rp,
        transaksi!inner (
          id,
          kode_transaksi,
          tanggal_transaksi,
          status,
          jenis_pembayaran,
          penjual:penjual_id (
            id,
            nama
          )
        ),
        jenis_buah:jenis_buah_id (
          id,
          kode,
          nama
        )
      ''');

      if (status != 'semua') {
        query = query.eq('transaksi.status', status);
      }
      if (jenisPembayaran != null &&
          jenisPembayaran.isNotEmpty &&
          jenisPembayaran != 'semua') {
        query = query.eq('transaksi.jenis_pembayaran', jenisPembayaran);
      }
      if (penjualId != null && penjualId.isNotEmpty) {
        query = query.eq('transaksi.penjual_id', penjualId);
      }
      if (startDate != null) {
        final startStr = startDate.toIso8601String().split('T').first;
        query = query.gte('transaksi.tanggal_transaksi', startStr);
      }
      if (endDate != null) {
        final endStr = endDate.toIso8601String().split('T').first;
        query = query.lte('transaksi.tanggal_transaksi', endStr);
      }

      final response = await query.order('id', ascending: true);
      final rawList = response as List<dynamic>;

      final items = rawList
          .map((item) =>
              LaporanPembelianItem.fromJson(item as Map<String, dynamic>))
          .toList();

      items.sort((a, b) {
        final dateCmp = b.tanggalTransaksi.compareTo(a.tanggalTransaksi);
        if (dateCmp != 0) return dateCmp;
        return b.kodeTransaksi.compareTo(a.kodeTransaksi);
      });
      return items;
    } catch (e) {
      throw Exception(
        'Gagal memuat data laporan pembelian dari database: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  /// Data simulasi lokal yang HANYA digunakan saat offline / demo mode
  List<LaporanPembelianItem> _getDemoLaporanPembelianItems({
    DateTime? startDate,
    DateTime? endDate,
    String? penjualId,
    String status = 'semua',
    String? jenisPembayaran,
  }) {
    final result = <LaporanPembelianItem>[];

    for (final trx in _demoDetailMap.values) {
      // Filter status
      if (status != 'semua' &&
          trx.status.toLowerCase() != status.toLowerCase()) {
        continue;
      }
      // Filter jenis pembayaran
      if (jenisPembayaran != null &&
          jenisPembayaran.isNotEmpty &&
          jenisPembayaran != 'semua' &&
          trx.jenisPembayaran != jenisPembayaran) {
        continue;
      }
      // Filter penjual
      if (penjualId != null &&
          penjualId.isNotEmpty &&
          trx.penjualId != penjualId) {
        continue;
      }
      // Filter tanggal
      if (startDate != null) {
        final s = DateTime(startDate.year, startDate.month, startDate.day);
        final t = DateTime(
          trx.tanggalTransaksi.year,
          trx.tanggalTransaksi.month,
          trx.tanggalTransaksi.day,
        );
        if (t.isBefore(s)) continue;
      }
      if (endDate != null) {
        final e =
            DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59);
        if (trx.tanggalTransaksi.isAfter(e)) continue;
      }

      for (final item in trx.items ?? <TransaksiItem>[]) {
        final potonganPct = item.persentasePotongan;
        final beratKotor = item.beratKotorKg;
        final potonganKg =
            (potonganPct > Decimal.zero && beratKotor > Decimal.zero)
                ? (beratKotor * potonganPct / Decimal.fromInt(100))
                    .toDecimal(scaleOnInfinitePrecision: 2)
                : Decimal.zero;

        result.add(LaporanPembelianItem(
          kodeTransaksi: trx.kodeTransaksi,
          tanggalTransaksi: trx.tanggalTransaksi,
          namaPenjual: trx.penjual?.nama ?? 'Penjual',
          jenisBuah: item.jenisBuah?.nama ?? _fruitNameForId(item.jenisBuahId),
          hargaPerKg: item.hargaPerKg,
          beratKotorKg: item.beratKotorKg,
          persentasePotongan: item.persentasePotongan,
          potonganKg: potonganKg,
          beratBersihKg: item.beratBersihKg,
          subtotal: item.subtotal,
          status: trx.status,
          jenisPembayaran: trx.jenisPembayaran,
        ));
      }
    }

    result.sort((a, b) {
      final dateCmp = b.tanggalTransaksi.compareTo(a.tanggalTransaksi);
      if (dateCmp != 0) return dateCmp;
      return b.kodeTransaksi.compareTo(a.kodeTransaksi);
    });
    return result;
  }

  // ===========================================================================
  // LOCAL DRIFT CACHE & OFFLINE FALLBACK HELPERS
  // ===========================================================================

  Future<void> _cacheRingkasanListToDrift(
    List<TransaksiRingkasan> list,
  ) async {
    final db = _db;
    if (db == null || list.isEmpty) return;
    final now = DateTime.now();

    for (final r in list) {
      try {
        final existingPenjual = await db.getLocalPenjualById(r.penjualId);
        if (existingPenjual == null) {
          await db.upsertLocalPenjual(
            LocalPenjualCompanion(
              id: Value(r.penjualId),
              nama: Value(r.namaPenjual),
              isActive: const Value(true),
              createdAt: Value(r.createdAt),
              updatedAt: Value(r.updatedAt ?? r.createdAt),
              isSynced: const Value(true),
              localUpdatedAt: Value(now),
            ),
          );
        }

        final existingTrx = await db.getLocalTransaksiById(r.id);
        if (existingTrx == null || existingTrx.isSynced) {
          await db.upsertLocalTransaksi(
            LocalTransaksiCompanion(
              id: Value(r.id),
              kodeTransaksi: Value(r.kodeTransaksi),
              penjualId: Value(r.penjualId),
              tanggalTransaksi: Value(r.tanggalTransaksi),
              status: Value(r.status),
              jenisPembayaran: Value(r.jenisPembayaran),
              catatan: Value(r.catatan),
              alasanPembatalan: Value(r.alasanPembatalan),
              createdBy: Value(r.createdBy),
              createdAt: Value(r.createdAt),
              updatedAt: Value(r.updatedAt ?? r.createdAt),
              isSynced: const Value(true),
              localUpdatedAt: Value(now),
            ),
          );
        }
      } catch (_) {}
    }
  }

  Future<void> _cacheTransaksiDetailToDrift(Transaksi trx) async {
    final db = _db;
    if (db == null) return;
    final now = DateTime.now();

    try {
      if (trx.penjual != null) {
        final p = trx.penjual!;
        final existingPenjual = await db.getLocalPenjualById(p.id);
        if (existingPenjual == null || existingPenjual.isSynced) {
          await db.upsertLocalPenjual(
            LocalPenjualCompanion(
              id: Value(p.id),
              nama: Value(p.nama),
              noTelepon: Value(p.noTelepon),
              alamat: Value(p.alamat),
              catatan: Value(p.catatan),
              isActive: Value(p.isActive),
              createdBy: Value(p.createdBy),
              createdAt: Value(p.createdAt),
              updatedAt: Value(p.updatedAt),
              isSynced: const Value(true),
              localUpdatedAt: Value(now),
            ),
          );
        }
      }

      final existingTrx = await db.getLocalTransaksiById(trx.id);
      if (existingTrx == null || existingTrx.isSynced) {
        await db.upsertLocalTransaksi(
          LocalTransaksiCompanion(
            id: Value(trx.id),
            kodeTransaksi: Value(trx.kodeTransaksi),
            penjualId: Value(trx.penjualId),
            tanggalTransaksi: Value(trx.tanggalTransaksi),
            status: Value(trx.status),
            jenisPembayaran: Value(trx.jenisPembayaran),
            catatan: Value(trx.catatan),
            alasanPembatalan: Value(trx.alasanPembatalan),
            createdBy: Value(trx.createdBy),
            createdAt: Value(trx.createdAt),
            updatedAt: Value(trx.updatedAt),
            isSynced: const Value(true),
            localUpdatedAt: Value(now),
          ),
        );

        if (trx.items != null) {
          final localItems = trx.items!.map((it) {
            return LocalTransaksiItemCompanion(
              id: Value(it.id),
              transaksiId: Value(trx.id),
              jenisBuahId: Value(it.jenisBuahId),
              hargaPerKg: Value(it.hargaPerKg.toString()),
              beratKotorKg: Value(it.beratKotorKg.toString()),
              persentasePotongan: Value(it.persentasePotongan.toString()),
              beratBersihKg: Value(it.beratBersihKg.toString()),
              nilaiPotonganRp: Value(it.nilaiPotonganRp.toString()),
              subtotal: Value(it.subtotal.toString()),
              createdAt: Value(it.createdAt),
              isSynced: const Value(true),
              localUpdatedAt: Value(now),
            );
          }).toList();
          await db.replaceItemsForTransaksi(trx.id, localItems);
        }
      }
    } catch (_) {}
  }

  Future<List<TransaksiRingkasan>> _getFilteredRingkasanFromDrift({
    DateTime? startDate,
    DateTime? endDate,
    String? penjualId,
    String? status,
    String? jenisPembayaran,
  }) async {
    final db = _db;
    if (db == null) return [];

    final localTrxList = await db.getAllLocalTransaksi();
    final allItems = await db.getAllLocalTransaksiItems();
    final allPenjual = await db.getAllLocalPenjual(includeInactive: true);

    final itemsByTrx = <String, List<LocalTransaksiItemData>>{};
    for (final it in allItems) {
      itemsByTrx.putIfAbsent(it.transaksiId, () => []).add(it);
    }
    final penjualMap = <String, LocalPenjualData>{
      for (final p in allPenjual) p.id: p,
    };

    final ringkasanList = <TransaksiRingkasan>[];
    for (final lt in localTrxList) {
      final items = itemsByTrx[lt.id] ?? const [];
      final totalKotor = items.fold<Decimal>(
        Decimal.zero,
        (sum, it) => sum + (Decimal.tryParse(it.beratKotorKg) ?? Decimal.zero),
      );
      final totalBersih = items.fold<Decimal>(
        Decimal.zero,
        (sum, it) => sum + (Decimal.tryParse(it.beratBersihKg) ?? Decimal.zero),
      );
      final totalPotongan = items.fold<Decimal>(
        Decimal.zero,
        (sum, it) =>
            sum + (Decimal.tryParse(it.nilaiPotonganRp) ?? Decimal.zero),
      );
      final totalNilai = items.fold<Decimal>(
        Decimal.zero,
        (sum, it) => sum + (Decimal.tryParse(it.subtotal) ?? Decimal.zero),
      );

      final namaPenjual = penjualMap[lt.penjualId]?.nama ?? 'Petani Sawit';

      ringkasanList.add(
        TransaksiRingkasan(
          id: lt.id,
          kodeTransaksi: lt.kodeTransaksi,
          tanggalTransaksi: lt.tanggalTransaksi,
          status: lt.status,
          jenisPembayaran: lt.jenisPembayaran,
          penjualId: lt.penjualId,
          namaPenjual: namaPenjual,
          totalBeratKotorKg: totalKotor,
          totalBeratBersihKg: totalBersih,
          totalPotonganRp: totalPotongan,
          totalNilai: totalNilai,
          catatan: lt.catatan,
          alasanPembatalan: lt.alasanPembatalan,
          createdBy: lt.createdBy,
          createdAt: lt.createdAt,
          updatedAt: lt.updatedAt,
        ),
      );
    }

    return _filterRingkasanItems(
      ringkasanList,
      startDate: startDate,
      endDate: endDate,
      penjualId: penjualId,
      status: status,
      jenisPembayaran: jenisPembayaran,
    );
  }

  Future<Transaksi?> _getTransaksiDetailFromDrift(String transaksiId) async {
    final db = _db;
    if (db == null) return null;

    final lt = await (db.select(db.localTransaksi)
          ..where((t) =>
              t.deletedAt.isNull() &
              (t.id.equals(transaksiId) | t.kodeTransaksi.equals(transaksiId))))
        .getSingleOrNull();
    if (lt == null) return null;

    final items = await db.getItemsByTransaksiId(lt.id);
    final lp = await db.getLocalPenjualById(lt.penjualId);
    final localFruits = await db.getAllLocalJenisBuah();
    final fruitMap = <int, LocalJenisBuahData>{
      for (final f in localFruits) f.id: f,
    };

    final mappedItems = items.map((it) {
      final hg = Decimal.tryParse(it.hargaPerKg) ?? Decimal.zero;
      final bk = Decimal.tryParse(it.beratKotorKg) ?? Decimal.zero;
      final pot = Decimal.tryParse(it.persentasePotongan) ?? Decimal.zero;
      final bb = Decimal.tryParse(it.beratBersihKg) ?? Decimal.zero;
      final np = Decimal.tryParse(it.nilaiPotonganRp) ?? Decimal.zero;
      final sub = Decimal.tryParse(it.subtotal) ?? Decimal.zero;
      final cachedFruit = fruitMap[it.jenisBuahId];

      return TransaksiItem(
        id: it.id,
        transaksiId: lt.id,
        jenisBuahId: it.jenisBuahId,
        hargaPerKg: hg,
        beratKotorKg: bk,
        persentasePotongan: pot,
        beratBersihKg: bb,
        nilaiPotonganRp: np,
        subtotal: sub,
        createdAt: it.createdAt,
        jenisBuah: JenisBuah(
          id: it.jenisBuahId,
          kode: cachedFruit?.kode ?? _fruitCodeForId(it.jenisBuahId),
          nama: cachedFruit?.nama ?? _fruitNameForId(it.jenisBuahId),
          isActive: cachedFruit?.isActive ?? true,
        ),
      );
    }).toList();

    final totalNilai = mappedItems.fold<Decimal>(
      Decimal.zero,
      (sum, it) => sum + it.subtotal,
    );

    return Transaksi(
      id: lt.id,
      kodeTransaksi: lt.kodeTransaksi,
      penjualId: lt.penjualId,
      tanggalTransaksi: lt.tanggalTransaksi,
      status: lt.status,
      jenisPembayaran: lt.jenisPembayaran,
      catatan: lt.catatan,
      alasanPembatalan: lt.alasanPembatalan,
      totalNilai: totalNilai,
      createdBy: lt.createdBy,
      createdAt: lt.createdAt,
      updatedAt: lt.updatedAt,
      penjual: lp != null
          ? Penjual(
              id: lp.id,
              nama: lp.nama,
              noTelepon: lp.noTelepon,
              alamat: lp.alamat,
              catatan: lp.catatan,
              isActive: lp.isActive,
              createdBy: lp.createdBy,
              createdAt: lp.createdAt,
              updatedAt: lp.updatedAt,
            )
          : Penjual(
              id: lt.penjualId,
              nama: 'Petani Sawit',
              createdAt: lt.createdAt,
              updatedAt: lt.updatedAt,
            ),
      items: mappedItems,
    );
  }

  /// Memastikan data lokal SQLite termuat ke in-memory demo list jika list masih kosong
  Future<void> ensureDemoLoaded() async {
    if (isDemoMode && _db != null && _demoRingkasanList.isEmpty) {
      await _loadDemoFromDatabase();
    }
  }

  Future<void> _loadDemoFromDatabase() async {
    final db = _db;
    if (db == null) return;
    final localList = await db.getAllLocalTransaksi();
    final localFruits = await db.getAllLocalJenisBuah();
    final fruitMap = <int, LocalJenisBuahData>{
      for (final f in localFruits) f.id: f,
    };

    for (final lt in localList) {
      if (_demoRingkasanList.any((t) => t.id == lt.id)) continue;
      final items = await db.getItemsByTransaksiId(lt.id);

      final totalKotor = items.fold<Decimal>(
        Decimal.zero,
        (sum, it) => sum + (Decimal.tryParse(it.beratKotorKg) ?? Decimal.zero),
      );
      final totalBersih = items.fold<Decimal>(
        Decimal.zero,
        (sum, it) => sum + (Decimal.tryParse(it.beratBersihKg) ?? Decimal.zero),
      );
      final totalNilai = items.fold<Decimal>(
        Decimal.zero,
        (sum, it) => sum + (Decimal.tryParse(it.subtotal) ?? Decimal.zero),
      );
      final totalPotongan = items.fold<Decimal>(
        Decimal.zero,
        (sum, it) =>
            sum + (Decimal.tryParse(it.nilaiPotonganRp) ?? Decimal.zero),
      );

      String namaPenjual = 'Petani Sawit';
      LocalPenjualData? localPenjual;
      try {
        localPenjual = await db.getLocalPenjualById(lt.penjualId);
        if (localPenjual != null) namaPenjual = localPenjual.nama;
      } catch (_) {}

      final ringkasan = TransaksiRingkasan(
        id: lt.id,
        kodeTransaksi: lt.kodeTransaksi,
        tanggalTransaksi: lt.tanggalTransaksi,
        status: lt.status,
        jenisPembayaran: lt.jenisPembayaran,
        penjualId: lt.penjualId,
        namaPenjual: namaPenjual,
        totalBeratKotorKg: totalKotor,
        totalBeratBersihKg: totalBersih,
        totalPotonganRp: totalPotongan,
        totalNilai: totalNilai,
        catatan: lt.catatan,
        alasanPembatalan: lt.alasanPembatalan,
        createdBy: lt.createdBy ?? 'demo-user-id-12345',
        createdAt: lt.createdAt,
        updatedAt: lt.updatedAt,
      );

      _demoRingkasanList.add(ringkasan);

      _demoDetailMap[lt.id] = Transaksi(
        id: lt.id,
        kodeTransaksi: lt.kodeTransaksi,
        penjualId: lt.penjualId,
        tanggalTransaksi: lt.tanggalTransaksi,
        status: lt.status,
        jenisPembayaran: lt.jenisPembayaran,
        catatan: lt.catatan,
        totalNilai: totalNilai,
        alasanPembatalan: lt.alasanPembatalan,
        createdBy: lt.createdBy ?? 'demo-user-id-12345',
        createdAt: lt.createdAt,
        updatedAt: lt.updatedAt,
        penjual: Penjual(
          id: lt.penjualId,
          nama: namaPenjual,
          noTelepon: localPenjual?.noTelepon,
          alamat: localPenjual?.alamat,
          catatan: localPenjual?.catatan,
          isActive: localPenjual?.isActive ?? true,
          createdAt: localPenjual?.createdAt ?? lt.createdAt,
          updatedAt: localPenjual?.updatedAt ?? lt.updatedAt,
        ),
        items: items.map((it) {
          final hg = Decimal.tryParse(it.hargaPerKg) ?? Decimal.zero;
          final bk = Decimal.tryParse(it.beratKotorKg) ?? Decimal.zero;
          final bb = Decimal.tryParse(it.beratBersihKg) ?? Decimal.zero;
          final pot = Decimal.tryParse(it.persentasePotongan) ?? Decimal.zero;
          final np = Decimal.tryParse(it.nilaiPotonganRp) ?? Decimal.zero;
          final sub = Decimal.tryParse(it.subtotal) ?? Decimal.zero;
          final cachedFruit = fruitMap[it.jenisBuahId];

          return TransaksiItem(
            id: it.id,
            transaksiId: lt.id,
            jenisBuahId: it.jenisBuahId,
            hargaPerKg: hg,
            beratKotorKg: bk,
            persentasePotongan: pot,
            beratBersihKg: bb,
            nilaiPotonganRp: np,
            subtotal: sub,
            createdAt: it.createdAt,
            jenisBuah: JenisBuah(
              id: it.jenisBuahId,
              kode: cachedFruit?.kode ?? _fruitCodeForId(it.jenisBuahId),
              nama: cachedFruit?.nama ?? _fruitNameForId(it.jenisBuahId),
              isActive: cachedFruit?.isActive ?? true,
            ),
          );
        }).toList(),
      );
    }
  }
}

final transaksiRepositoryProvider = Provider<TransaksiRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  final db = ref.watch(appDatabaseProvider);
  return TransaksiRepository(client, db);
});
