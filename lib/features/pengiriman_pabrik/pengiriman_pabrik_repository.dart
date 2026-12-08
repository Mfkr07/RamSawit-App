import 'dart:math';
import 'package:decimal/decimal.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/database/app_database.dart';
import '../../core/supabase_client.dart';
import '../../core/utils/app_exception_helper.dart';
import '../../models/pabrik.dart';
import '../../models/pengiriman_pabrik.dart';
import '../../models/paginated_result.dart';

/// Repository untuk mengelola data pengiriman penjualan ke pabrik (tabel `public.pengiriman_pabrik`).
/// Mendukung alur 2 fase, presisi Decimal penuh (anti-double), dan offline-first Drift v3.
class PengirimanPabrikRepository {
  final SupabaseClient? _client;
  final AppDatabase? _db;

  static final List<PengirimanPabrik> _demoList = [];

  static void seedDemoDataForTesting() {
    _demoList.clear();
    _demoList.addAll([
      PengirimanPabrik(
        id: 'krm-demo-001',
        kodePengiriman: 'KRM-20260906-0001',
        pabrikId: 'pb-001',
        platNomor: 'BM 8899 XX',
        namaSopir: 'Pak Wardi',
        tanggalKirim: DateTime.now().subtract(const Duration(days: 1)),
        beratDikirimKg: Decimal.parse('8500.00'),
        beratSampaiKg: Decimal.parse('8500.00'),
        beratDitolakKg: Decimal.parse('150.00'),
        beratDiterimaKg: Decimal.parse('8350.00'),
        persentasePotonganPabrik: Decimal.parse('2.50'),
        beratBersihKg: Decimal.parse('8141.25'),
        susutBuahKg: Decimal.zero,
        hargaJualPerKg: Decimal.parse('2450.00'),
        nilaiPotonganRp: Decimal.parse('511387.50'),
        totalNilaiJual: Decimal.parse('19946062.50'),
        status: 'selesai',
        catatan: 'Pengiriman TBS kebun plasma blok B',
        createdBy: 'demo-user-id-12345',
        createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
        updatedAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
        pabrik: Pabrik(
          id: 'pb-001',
          nama: 'PT Sawit Inti Riau',
          alamat: 'Jl. Raya Lintas Timur KM 45, Pelalawan',
          kontak: '08117654321',
          isActive: true,
          createdAt: DateTime.now().subtract(const Duration(days: 20)),
          updatedAt: DateTime.now().subtract(const Duration(days: 20)),
        ),
      ),
      PengirimanPabrik(
        id: 'krm-demo-002',
        kodePengiriman: 'KRM-20260907-0002',
        pabrikId: 'pb-001',
        platNomor: 'BM 1234 YZ',
        namaSopir: 'Pak Joko',
        tanggalKirim: DateTime.now(),
        beratDikirimKg: Decimal.parse('9200.00'),
        status: 'berangkat',
        catatan: 'Truk dalam perjalanan ke PKS',
        createdBy: 'demo-user-id-12345',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
        pabrik: Pabrik(
          id: 'pb-001',
          nama: 'PT Sawit Inti Riau',
          alamat: 'Jl. Raya Lintas Timur KM 45, Pelalawan',
          kontak: '08117654321',
          isActive: true,
          createdAt: DateTime.now().subtract(const Duration(days: 20)),
          updatedAt: DateTime.now().subtract(const Duration(days: 20)),
        ),
      ),
    ]);
  }

  static void clearDemoData() {
    _demoList.clear();
  }

  static List<PengirimanPabrik> get demoList => _demoList;

  PengirimanPabrikRepository([this._client, this._db]);

  bool get isDemoMode => !SupabaseConfig.isConfigured || _client == null;

  static final Random _rng = Random();

  static String _generateUuidV4() {
    final bytes = List<int>.generate(16, (_) => _rng.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    String hex(int b) => b.toRadixString(16).padLeft(2, '0');
    final h = bytes.map(hex).join();
    return '${h.substring(0, 8)}-${h.substring(8, 12)}-'
        '${h.substring(12, 16)}-${h.substring(16, 20)}-${h.substring(20, 32)}';
  }

  static Decimal? _parseNullableDec(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    return Decimal.tryParse(raw);
  }

  PengirimanPabrik _fromLocalRow(
    LocalPengirimanPabrikData row, {
    Pabrik? pabrik,
  }) {
    return PengirimanPabrik(
      id: row.id,
      kodePengiriman: row.kodePengiriman,
      pabrikId: row.pabrikId,
      platNomor: row.platNomor,
      namaSopir: row.namaSopir,
      tanggalKirim: row.tanggalKirim,
      beratDikirimKg: Decimal.tryParse(row.beratDikirimKg) ?? Decimal.zero,
      beratSampaiKg: _parseNullableDec(row.beratSampaiKg),
      beratDitolakKg: _parseNullableDec(row.beratDitolakKg),
      persentasePotonganPabrik: _parseNullableDec(row.persentasePotonganPabrik),
      hargaJualPerKg: _parseNullableDec(row.hargaJualPerKg),
      potonganLainnyaRp: _parseNullableDec(row.potonganLainnyaRp),
      potonganSortasiPerKg: _parseNullableDec(row.potonganSortasiPerKg),
      beratDiterimaKg: _parseNullableDec(row.beratDiterimaKg),
      beratBersihKg: _parseNullableDec(row.beratBersihKg),
      susutBuahKg: _parseNullableDec(row.susutBuahKg),
      nilaiPotonganRp: _parseNullableDec(row.nilaiPotonganRp),
      nilaiPotonganSortasiRp: _parseNullableDec(row.nilaiPotonganSortasiRp),
      totalNilaiJual: _parseNullableDec(row.totalNilaiJual),
      status: row.status,
      catatan: row.catatan,
      createdBy: row.createdBy,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      pabrik: pabrik,
    );
  }

  LocalPengirimanPabrikCompanion _toLocalCompanion(
    PengirimanPabrik krm, {
    required bool isSynced,
  }) {
    return LocalPengirimanPabrikCompanion(
      id: Value(krm.id),
      kodePengiriman: Value(krm.kodePengiriman),
      pabrikId: Value(krm.pabrikId),
      platNomor: Value(krm.platNomor),
      namaSopir: Value(krm.namaSopir),
      tanggalKirim: Value(krm.tanggalKirim),
      beratDikirimKg: Value(krm.beratDikirimKg.toString()),
      beratSampaiKg: Value(krm.beratSampaiKg?.toString()),
      beratDitolakKg: Value(krm.beratDitolakKg?.toString()),
      persentasePotonganPabrik:
          Value(krm.persentasePotonganPabrik?.toString()),
      hargaJualPerKg: Value(krm.hargaJualPerKg?.toString()),
      potonganLainnyaRp: Value(krm.potonganLainnyaRp?.toString()),
      potonganSortasiPerKg: Value(krm.potonganSortasiPerKg?.toString()),
      beratDiterimaKg: Value(krm.beratDiterimaKg?.toString()),
      beratBersihKg: Value(krm.beratBersihKg?.toString()),
      susutBuahKg: Value(krm.susutBuahKg?.toString()),
      nilaiPotonganRp: Value(krm.nilaiPotonganRp?.toString()),
      nilaiPotonganSortasiRp: Value(krm.nilaiPotonganSortasiRp?.toString()),
      totalNilaiJual: Value(krm.totalNilaiJual?.toString()),
      status: Value(krm.status),
      catatan: Value(krm.catatan),
      createdBy: Value(krm.createdBy),
      createdAt: Value(krm.createdAt),
      updatedAt: Value(krm.updatedAt),
      isSynced: Value(isSynced),
      localUpdatedAt: Value(DateTime.now()),
    );
  }

  Future<Map<String, Pabrik>> _loadLocalPabrikMap() async {
    final db = _db;
    if (db == null) return const {};
    try {
      final rows = await db.getAllLocalPabrik(includeInactive: true);
      return {
        for (final r in rows)
          r.id: Pabrik(
            id: r.id,
            nama: r.nama,
            alamat: r.alamat,
            kontak: r.kontak,
            isActive: r.isActive,
            createdBy: r.createdBy,
            createdAt: r.createdAt,
            updatedAt: r.updatedAt,
          ),
      };
    } catch (_) {
      return const {};
    }
  }

  Future<void> _ensureLocalPabrikCached(Pabrik? pabrik, String pabrikId) async {
    final db = _db;
    if (db == null) return;
    try {
      final existing = await db.getLocalPabrikById(pabrikId);
      if (pabrik != null && (existing == null || existing.isSynced)) {
        await db.upsertLocalPabrik(
          LocalPabrikCompanion(
            id: Value(pabrik.id),
            nama: Value(pabrik.nama),
            alamat: Value(pabrik.alamat),
            kontak: Value(pabrik.kontak),
            isActive: Value(pabrik.isActive),
            createdBy: Value(pabrik.createdBy),
            createdAt: Value(pabrik.createdAt),
            updatedAt: Value(pabrik.updatedAt),
            isSynced: const Value(true),
            localUpdatedAt: Value(DateTime.now()),
          ),
        );
      }
    } catch (_) {}
  }

  List<PengirimanPabrik> _applyLocalFilters(
    List<PengirimanPabrik> source, {
    String? searchQuery,
    String? pabrikId,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    var list = List<PengirimanPabrik>.from(source);

    if (pabrikId != null && pabrikId.isNotEmpty) {
      list = list.where((k) => k.pabrikId == pabrikId).toList();
    }

    if (status != null && status.isNotEmpty) {
      list = list.where((k) => k.status == status).toList();
    }

    if (startDate != null) {
      final startDay = DateTime(startDate.year, startDate.month, startDate.day);
      list = list.where((k) {
        final d = DateTime(
          k.tanggalKirim.year,
          k.tanggalKirim.month,
          k.tanggalKirim.day,
        );
        return !d.isBefore(startDay);
      }).toList();
    }

    if (endDate != null) {
      final endDay = DateTime(endDate.year, endDate.month, endDate.day);
      list = list.where((k) {
        final d = DateTime(
          k.tanggalKirim.year,
          k.tanggalKirim.month,
          k.tanggalKirim.day,
        );
        return !d.isAfter(endDay);
      }).toList();
    }

    if (searchQuery != null && searchQuery.trim().isNotEmpty) {
      final query = searchQuery.trim().toLowerCase();
      list = list.where((k) {
        final matchKode = k.kodePengiriman.toLowerCase().contains(query);
        final matchPlat = k.platNomor.toLowerCase().contains(query);
        final matchSopir = k.namaSopir.toLowerCase().contains(query);
        final matchPabrik =
            k.pabrik?.nama.toLowerCase().contains(query) ?? false;
        return matchKode || matchPlat || matchSopir || matchPabrik;
      }).toList();
    }

    list.sort((a, b) => b.tanggalKirim.compareTo(a.tanggalKirim));
    return list;
  }

  Future<void> _ensureDemoLoadedFromDrift() async {
    final db = _db;
    if (db == null) return;
    try {
      final localRows = await db.getAllLocalPengirimanPabrik();
      final pabrikMap = await _loadLocalPabrikMap();
      final existingIds = _demoList.map((e) => e.id).toSet();
      for (final row in localRows) {
        if (!existingIds.contains(row.id)) {
          _demoList.add(
            _fromLocalRow(row, pabrik: pabrikMap[row.pabrikId]),
          );
        }
      }
    } catch (_) {}
  }

  /// Mengambil daftar riwayat pengiriman ke pabrik
  Future<List<PengirimanPabrik>> getPengirimanList({
    String? searchQuery,
    String? pabrikId,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    if (isDemoMode) {
      await _ensureDemoLoadedFromDrift();
      await Future.delayed(const Duration(milliseconds: 200));
      return _applyLocalFilters(
        _demoList,
        searchQuery: searchQuery,
        pabrikId: pabrikId,
        status: status,
        startDate: startDate,
        endDate: endDate,
      );
    }

    try {
      var queryBuilder = _client!
          .from('pengiriman_pabrik')
          .select('*, pabrik:pabrik_id(*)');

      if (pabrikId != null && pabrikId.isNotEmpty) {
        queryBuilder = queryBuilder.eq('pabrik_id', pabrikId);
      }

      if (status != null && status.isNotEmpty) {
        queryBuilder = queryBuilder.eq('status', status);
      }

      if (startDate != null) {
        final startStr = startDate.toIso8601String().split('T').first;
        queryBuilder = queryBuilder.gte('tanggal_kirim', startStr);
      }

      if (endDate != null) {
        final endStr = endDate.toIso8601String().split('T').first;
        queryBuilder = queryBuilder.lte('tanggal_kirim', endStr);
      }

      final response =
          await queryBuilder.order('tanggal_kirim', ascending: false);
      final cloudList = (response as List<dynamic>)
          .map((item) =>
              PengirimanPabrik.fromJson(item as Map<String, dynamic>))
          .toList();

      final db = _db;
      if (db != null) {
        try {
          for (final k in cloudList) {
            await _ensureLocalPabrikCached(k.pabrik, k.pabrikId);
            final existing = await db.getLocalPengirimanById(k.id);
            if (existing == null || existing.isSynced) {
              await db.upsertLocalPengirimanPabrik(
                _toLocalCompanion(k, isSynced: true),
              );
            }
          }
        } catch (_) {}
      }

      if (searchQuery != null && searchQuery.trim().isNotEmpty) {
        return _applyLocalFilters(
          cloudList,
          searchQuery: searchQuery,
          pabrikId: pabrikId,
          status: status,
          startDate: startDate,
          endDate: endDate,
        );
      }

      return cloudList;
    } catch (e) {
      final db = _db;
      if (db != null && e is! AuthException) {
        try {
          final localRows = await db.getAllLocalPengirimanPabrik();
          final pabrikMap = await _loadLocalPabrikMap();
          final localList = localRows
              .map((r) => _fromLocalRow(r, pabrik: pabrikMap[r.pabrikId]))
              .toList();
          return _applyLocalFilters(
            localList,
            searchQuery: searchQuery,
            pabrikId: pabrikId,
            status: status,
            startDate: startDate,
            endDate: endDate,
          );
        } catch (_) {}
      }
      throw Exception(
        'Gagal memuat daftar pengiriman: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  /// Mengambil daftar riwayat pengiriman ke pabrik dengan paginasi server-side
  Future<PaginatedResult<PengirimanPabrik>> getPengirimanPaginated({
    int page = 1,
    int pageSize = 20,
    String? searchQuery,
    String? pabrikId,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 150));
      final all = await getPengirimanList(
        searchQuery: searchQuery,
        pabrikId: pabrikId,
        status: status,
        startDate: startDate,
        endDate: endDate,
      );
      return _paginate(all, page: page, pageSize: pageSize);
    }

    try {
      var queryBuilder = _client!
          .from('pengiriman_pabrik')
          .select('*, pabrik:pabrik_id(*)');

      if (pabrikId != null && pabrikId.isNotEmpty) {
        queryBuilder = queryBuilder.eq('pabrik_id', pabrikId);
      }
      if (status != null && status.isNotEmpty) {
        queryBuilder = queryBuilder.eq('status', status);
      }
      if (startDate != null) {
        final startStr = startDate.toIso8601String().split('T').first;
        queryBuilder = queryBuilder.gte('tanggal_kirim', startStr);
      }
      if (endDate != null) {
        final endStr = endDate.toIso8601String().split('T').first;
        queryBuilder = queryBuilder.lte('tanggal_kirim', endStr);
      }

      var countQuery = _client.from('pengiriman_pabrik').select('id');
      if (pabrikId != null && pabrikId.isNotEmpty) {
        countQuery = countQuery.eq('pabrik_id', pabrikId);
      }
      if (status != null && status.isNotEmpty) {
        countQuery = countQuery.eq('status', status);
      }
      if (startDate != null) {
        final startStr = startDate.toIso8601String().split('T').first;
        countQuery = countQuery.gte('tanggal_kirim', startStr);
      }
      if (endDate != null) {
        final endStr = endDate.toIso8601String().split('T').first;
        countQuery = countQuery.lte('tanggal_kirim', endStr);
      }

      final countResponse = await countQuery;
      final totalCount = (countResponse as List).length;

      final from = (page - 1) * pageSize;
      final to = from + pageSize - 1;

      final response = await queryBuilder
          .order('tanggal_kirim', ascending: false)
          .range(from, to);

      final list = (response as List<dynamic>)
          .map((item) =>
              PengirimanPabrik.fromJson(item as Map<String, dynamic>))
          .toList();

      return PaginatedResult(
        items: list,
        totalCount: totalCount,
        page: page,
        pageSize: pageSize,
      );
    } catch (e) {
      final db = _db;
      if (db != null && e is! AuthException) {
        try {
          final localRows = await db.getAllLocalPengirimanPabrik();
          final pabrikMap = await _loadLocalPabrikMap();
          final filtered = _applyLocalFilters(
            localRows
                .map((r) => _fromLocalRow(r, pabrik: pabrikMap[r.pabrikId]))
                .toList(),
            searchQuery: searchQuery,
            pabrikId: pabrikId,
            status: status,
            startDate: startDate,
            endDate: endDate,
          );
          return _paginate(filtered, page: page, pageSize: pageSize);
        } catch (_) {}
      }
      throw Exception(
        'Gagal memuat daftar pengiriman: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  PaginatedResult<PengirimanPabrik> _paginate(
    List<PengirimanPabrik> all, {
    required int page,
    required int pageSize,
  }) {
    final totalCount = all.length;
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
    return PaginatedResult(
      items: all.sublist(fromIndex, toIndex),
      totalCount: totalCount,
      page: page,
      pageSize: pageSize,
    );
  }

  /// Simpan Pengiriman Baru ke Pabrik (Fase 1: Keberangkatan Truk)
  Future<PengirimanPabrik> createPengiriman({
    required String pabrikId,
    required String platNomor,
    required String namaSopir,
    required DateTime tanggalKirim,
    Decimal? beratDikirimKg,
    Decimal? beratKotorKg,
    String? catatan,
    String? createdBy,
    Pabrik? pabrikModel,
  }) async {
    final beratKirim = beratDikirimKg ?? beratKotorKg ?? Decimal.zero;
    if (beratKirim <= Decimal.zero) {
      throw Exception('Berat Dikirim harus lebih besar dari 0 kg.');
    }
    if (platNomor.trim().isEmpty) {
      throw Exception('Plat nomor truk wajib diisi.');
    }
    if (namaSopir.trim().isEmpty) {
      throw Exception('Nama sopir truk wajib diisi.');
    }

    final cleanPlat = platNomor.trim().toUpperCase();
    final cleanSopir = namaSopir.trim();
    final cleanCatatan =
        catatan?.trim().isEmpty == true ? null : catatan?.trim();
    final now = DateTime.now();

    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 250));

      final tanggalStr =
          '${tanggalKirim.year}${tanggalKirim.month.toString().padLeft(2, '0')}${tanggalKirim.day.toString().padLeft(2, '0')}';
      final seq = (_demoList.length + 1).toString().padLeft(4, '0');
      final kodeOtomatis = 'KRM-$tanggalStr-$seq';

      final newPengiriman = PengirimanPabrik(
        id: 'krm-demo-${now.millisecondsSinceEpoch}',
        kodePengiriman: kodeOtomatis,
        pabrikId: pabrikId,
        platNomor: cleanPlat,
        namaSopir: cleanSopir,
        tanggalKirim: tanggalKirim,
        beratDikirimKg: beratKirim,
        status: 'berangkat',
        catatan: cleanCatatan,
        createdBy: createdBy ?? 'demo-user-id-12345',
        createdAt: now,
        updatedAt: now,
        pabrik: pabrikModel,
      );

      _demoList.insert(0, newPengiriman);

      final db = _db;
      if (db != null) {
        try {
          await _ensureLocalPabrikCached(pabrikModel, pabrikId);
          await db.upsertLocalPengirimanPabrik(
            _toLocalCompanion(newPengiriman, isSynced: false),
          );
        } catch (_) {}
      }

      return newPengiriman;
    }

    final draftId = _generateUuidV4();
    final tanggalStr = tanggalKirim.toIso8601String().split('T').first;
    final dateCompact = tanggalStr.replaceAll('-', '');
    final localKode =
        'KRM-$dateCompact-${draftId.substring(0, 6).toUpperCase()}';

    final localDraft = PengirimanPabrik(
      id: draftId,
      kodePengiriman: localKode,
      pabrikId: pabrikId,
      platNomor: cleanPlat,
      namaSopir: cleanSopir,
      tanggalKirim: tanggalKirim,
      beratDikirimKg: beratKirim,
      status: 'berangkat',
      catatan: cleanCatatan,
      createdBy: createdBy,
      createdAt: now,
      updatedAt: now,
      pabrik: pabrikModel,
    );

    final db = _db;
    if (db != null) {
      try {
        await _ensureLocalPabrikCached(pabrikModel, pabrikId);
        await db.upsertLocalPengirimanPabrik(
          _toLocalCompanion(localDraft, isSynced: false),
        );
      } catch (_) {}
    }

    try {
      final insertData = {
        'id': draftId,
        'pabrik_id': pabrikId,
        'plat_nomor': cleanPlat,
        'nama_sopir': cleanSopir,
        'tanggal_kirim': tanggalStr,
        'berat_dikirim_kg': beratKirim.toString(),
        'status': 'berangkat',
        'catatan': cleanCatatan,
        'created_by': ?createdBy,
      };

      final response = await _client!
          .from('pengiriman_pabrik')
          .insert(insertData)
          .select('*, pabrik:pabrik_id(*)')
          .single();

      final saved = PengirimanPabrik.fromJson(response);

      if (db != null) {
        try {
          await _ensureLocalPabrikCached(saved.pabrik, saved.pabrikId);
          await db.upsertLocalPengirimanPabrik(
            _toLocalCompanion(saved, isSynced: true),
          );
        } catch (_) {}
      }

      return saved;
    } catch (e) {
      if (e is! PostgrestException && db != null) {
        return localDraft;
      }
      if (db != null) {
        try {
          await (db.delete(db.localPengirimanPabrik)
                ..where((t) => t.id.equals(draftId)))
              .go();
        } catch (_) {}
      }
      throw Exception(
        'Gagal mencatat keberangkatan truk ke pabrik: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  /// Selesaikan Pengiriman ke Pabrik (Fase 2: Penyelesaian Nota Hasil Pabrik)
  Future<PengirimanPabrik> selesaikanPengirimanFase2({
    required String id,
    required Decimal beratSampaiKg,
    Decimal? beratDitolakKg,
    Decimal? persentasePotonganPabrik,
    required Decimal hargaJualPerKg,
    Decimal? potonganLainnyaRp,
    Decimal? potonganSortasiPerKg,
    String? catatan,
  }) async {
    final ditolak = beratDitolakKg ?? Decimal.zero;
    final potongan = persentasePotonganPabrik ?? Decimal.zero;

    if (beratSampaiKg <= Decimal.zero) {
      throw Exception('Berat Sampai wajib diisi dan lebih besar dari 0 kg.');
    }
    if (ditolak < Decimal.zero) {
      throw Exception('Berat Ditolak tidak boleh bernilai negatif.');
    }
    if (ditolak > beratSampaiKg) {
      throw Exception(
          'Berat Ditolak tidak boleh lebih besar dari Berat Sampai ($beratSampaiKg kg).');
    }
    if (potongan < Decimal.zero || potongan > Decimal.fromInt(100)) {
      throw Exception(
          'Potongan Pabrik harus berada di rentang 0% hingga 100%.');
    }
    if (hargaJualPerKg <= Decimal.zero) {
      throw Exception(
          'Harga Jual per kg wajib diisi dan lebih besar dari Rp 0.');
    }
    if (potonganLainnyaRp != null && potonganLainnyaRp < Decimal.zero) {
      throw Exception('Potongan Lainnya tidak boleh bernilai negatif.');
    }
    if (potonganSortasiPerKg != null && potonganSortasiPerKg < Decimal.zero) {
      throw Exception('Potongan Sortasi per kg tidak boleh bernilai negatif.');
    }

    final now = DateTime.now();

    PengirimanPabrik buildCompleted(PengirimanPabrik existing) {
      final susutBuah = existing.beratDikirimKg - beratSampaiKg;
      final beratDiterima = beratSampaiKg - ditolak;
      final beratBersih = (beratDiterima *
              (Decimal.fromInt(100) - potongan) /
              Decimal.fromInt(100))
          .toDecimal(scaleOnInfinitePrecision: 2);
      final nilaiPotongan = (hargaJualPerKg *
              beratDiterima *
              potongan /
              Decimal.fromInt(100))
          .toDecimal(scaleOnInfinitePrecision: 2);
      final nilaiSortasi =
          ((potonganSortasiPerKg ?? Decimal.zero) * beratSampaiKg)
              .round(scale: 2);
      final totalNilai = ((hargaJualPerKg * beratBersih) -
              (potonganLainnyaRp ?? Decimal.zero) -
              nilaiSortasi)
          .round(scale: 2);

      final cleanInputCatatan = catatan?.trim() ?? '';
      String? updatedCatatan = existing.catatan;
      if (cleanInputCatatan.isNotEmpty) {
        if (existing.catatan == null || existing.catatan!.trim().isEmpty) {
          updatedCatatan = cleanInputCatatan;
        } else if (cleanInputCatatan == existing.catatan!.trim()) {
          // Cegah duplikasi catatan lama ketika user tidak mengubah field catatan
          updatedCatatan = existing.catatan!.trim();
        } else if (cleanInputCatatan.startsWith(existing.catatan!.trim())) {
          updatedCatatan = cleanInputCatatan;
        } else {
          updatedCatatan = '${existing.catatan!.trim()}\n$cleanInputCatatan';
        }
      }

      return existing.copyWith(
        beratSampaiKg: beratSampaiKg,
        beratDitolakKg: ditolak,
        beratDiterimaKg: beratDiterima,
        persentasePotonganPabrik: potongan,
        beratBersihKg: beratBersih,
        susutBuahKg: susutBuah,
        hargaJualPerKg: hargaJualPerKg,
        nilaiPotonganRp: nilaiPotongan,
        potonganLainnyaRp: potonganLainnyaRp,
        potonganSortasiPerKg: potonganSortasiPerKg,
        nilaiPotonganSortasiRp: nilaiSortasi,
        totalNilaiJual: totalNilai,
        status: 'selesai',
        catatan: updatedCatatan,
        updatedAt: now,
      );
    }

    if (isDemoMode) {
      await _ensureDemoLoadedFromDrift();
      await Future.delayed(const Duration(milliseconds: 250));
      final idx = _demoList.indexWhere((k) => k.id == id);
      if (idx == -1) {
        throw Exception('Pengiriman dengan ID "$id" tidak ditemukan.');
      }

      final completed = buildCompleted(_demoList[idx]);
      _demoList[idx] = completed;

      final db = _db;
      if (db != null) {
        try {
          await db.upsertLocalPengirimanPabrik(
            _toLocalCompanion(completed, isSynced: false),
          );
        } catch (_) {}
      }

      return completed;
    }

    final db = _db;
    PengirimanPabrik? localCompleted;
    if (db != null) {
      try {
        final localRow = await db.getLocalPengirimanById(id);
        if (localRow != null) {
          final pabrikMap = await _loadLocalPabrikMap();
          localCompleted = buildCompleted(
            _fromLocalRow(localRow, pabrik: pabrikMap[localRow.pabrikId]),
          );
          await db.upsertLocalPengirimanPabrik(
            _toLocalCompanion(localCompleted, isSynced: false),
          );
        }
      } catch (_) {}
    }

    try {
      final cleanCatatan =
          catatan != null && catatan.trim().isNotEmpty ? catatan.trim() : null;
      final updateData = {
        'berat_sampai_kg': beratSampaiKg.toString(),
        'berat_ditolak_kg': ditolak.toString(),
        'persentase_potongan_pabrik': potongan.toString(),
        'harga_jual_per_kg': hargaJualPerKg.toString(),
        'potongan_lainnya_rp': potonganLainnyaRp?.toString(),
        'potongan_sortasi_per_kg': potonganSortasiPerKg?.toString(),
        'status': 'selesai',
        'catatan': ?cleanCatatan,
        'updated_at': now.toIso8601String(),
      };

      final response = await _client!
          .from('pengiriman_pabrik')
          .update(updateData)
          .eq('id', id)
          .select('*, pabrik:pabrik_id(*)')
          .single();

      final saved = PengirimanPabrik.fromJson(response);

      if (db != null) {
        try {
          await _ensureLocalPabrikCached(saved.pabrik, saved.pabrikId);
          await db.upsertLocalPengirimanPabrik(
            _toLocalCompanion(saved, isSynced: true),
          );
        } catch (_) {}
      }

      return saved;
    } catch (e) {
      if (e is! PostgrestException && localCompleted != null) {
        return localCompleted;
      }
      throw Exception(
        'Gagal menyelesaikan pengiriman ke pabrik: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  /// Membatalkan pengiriman (status -> dibatalkan), dapat dilakukan dari status 'berangkat' maupun 'selesai'.
  Future<void> cancelPengiriman(String id, String? alasan) async {
    final cleanAlasan = alasan?.trim();
    if (cleanAlasan == null || cleanAlasan.isEmpty) {
      throw Exception('Alasan pembatalan pengiriman wajib diisi.');
    }

    final now = DateTime.now();

    if (isDemoMode) {
      await _ensureDemoLoadedFromDrift();
      await Future.delayed(const Duration(milliseconds: 200));
      final idx = _demoList.indexWhere((k) => k.id == id);
      if (idx != -1) {
        final cur = _demoList[idx];
        final newCatatan = cur.catatan != null && cur.catatan!.isNotEmpty
            ? '${cur.catatan}\n[Dibatalkan: $cleanAlasan]'
            : '[Dibatalkan: $cleanAlasan]';

        final cancelled = cur.copyWith(
          status: 'dibatalkan',
          catatan: newCatatan,
          updatedAt: now,
        );
        _demoList[idx] = cancelled;

        final db = _db;
        if (db != null) {
          try {
            await db.upsertLocalPengirimanPabrik(
              _toLocalCompanion(cancelled, isSynced: false),
            );
          } catch (_) {}
        }
      }
      return;
    }

    final db = _db;
    String? localCatatan;
    if (db != null) {
      try {
        final localRow = await db.getLocalPengirimanById(id);
        if (localRow != null) {
          final existing = localRow.catatan;
          localCatatan = existing != null && existing.isNotEmpty
              ? '$existing\n[Dibatalkan: $cleanAlasan]'
              : '[Dibatalkan: $cleanAlasan]';
          await (db.update(db.localPengirimanPabrik)
                ..where((k) => k.id.equals(id)))
              .write(
            LocalPengirimanPabrikCompanion(
              status: const Value('dibatalkan'),
              catatan: Value(localCatatan),
              updatedAt: Value(now),
              localUpdatedAt: Value(now),
              isSynced: const Value(false),
            ),
          );
        }
      } catch (_) {}
    }

    try {
      final cur = await _client!
          .from('pengiriman_pabrik')
          .select('catatan')
          .eq('id', id)
          .single();

      final existingCatatan = cur['catatan'] as String?;
      final newCatatan = existingCatatan != null && existingCatatan.isNotEmpty
          ? '$existingCatatan\n[Dibatalkan: $cleanAlasan]'
          : '[Dibatalkan: $cleanAlasan]';

      await _client.from('pengiriman_pabrik').update({
        'status': 'dibatalkan',
        'catatan': newCatatan,
        'updated_at': now.toIso8601String(),
      }).eq('id', id);

      if (db != null) {
        try {
          await db.markPengirimanPabrikSynced(id);
        } catch (_) {}
      }
    } catch (e) {
      if (e is! PostgrestException && db != null && localCatatan != null) {
        return;
      }
      throw Exception(
        'Gagal membatalkan pengiriman: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }
}

final pengirimanPabrikRepositoryProvider =
    Provider<PengirimanPabrikRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  final db = ref.watch(appDatabaseProvider);
  return PengirimanPabrikRepository(client, db);
});
