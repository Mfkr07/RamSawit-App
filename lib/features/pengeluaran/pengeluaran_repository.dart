import 'dart:math';
import 'package:decimal/decimal.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/database/app_database.dart';
import '../../core/supabase_client.dart';
import '../../core/utils/app_exception_helper.dart';
import '../../models/paginated_result.dart';
import '../../models/pengeluaran.dart';

/// Repository untuk pencatatan dan riwayat pengeluaran operasional (`public.pengeluaran`).
/// Mendukung filter metode pembayaran, presisi Decimal penuh, dan offline-first Drift v3.
class PengeluaranRepository {
  final SupabaseClient? _client;
  final AppDatabase? _db;

  static final List<Pengeluaran> _demoList = [];
  static List<Pengeluaran> get demoList => _demoList;

  static const Map<int, String> _defaultJenisNames = {
    1: 'BBM/Transportasi',
    2: 'Gaji/Upah',
    3: 'Perawatan Kendaraan',
    4: 'Operasional Kantor',
    5: 'Lain-lain',
  };

  static void seedDemoDataForTesting() {
    _demoList.clear();
    _demoList.addAll([
      Pengeluaran(
        id: 'pg-001',
        tanggalPengeluaran: DateTime.now(),
        jenisPengeluaranId: 1,
        jenisPengeluaranNama: 'BBM/Transportasi',
        keterangan: 'Beli solar truk pelangsir 50 liter',
        nominal: Decimal.parse('340000'),
        metodePembayaran: 'tunai',
        createdBy: 'admin-001',
        createdByName: 'Admin Sawit',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Pengeluaran(
        id: 'pg-002',
        tanggalPengeluaran: DateTime.now().subtract(const Duration(days: 1)),
        jenisPengeluaranId: 5,
        jenisPengeluaranNama: 'Lain-lain',
        keterangan: 'Beli air galon & konsumsi ramp',
        nominal: Decimal.parse('85000'),
        metodePembayaran: 'tunai',
        createdBy: 'kasir-001',
        createdByName: 'Kasir Utama',
        createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
        updatedAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
      ),
      Pengeluaran(
        id: 'pg-003',
        tanggalPengeluaran: DateTime.now().subtract(const Duration(days: 3)),
        jenisPengeluaranId: 3,
        jenisPengeluaranNama: 'Perawatan Kendaraan',
        keterangan: 'Tambal ban dan ganti oli gardan dump truck',
        nominal: Decimal.parse('450000'),
        metodePembayaran: 'non_tunai',
        createdBy: 'admin-001',
        createdByName: 'Admin Sawit',
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        updatedAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
      Pengeluaran(
        id: 'pg-004',
        tanggalPengeluaran: DateTime.now().subtract(const Duration(days: 6)),
        jenisPengeluaranId: 2,
        jenisPengeluaranNama: 'Gaji/Upah',
        keterangan: 'Upah mingguan kuli muat sawit (2 orang)',
        nominal: Decimal.parse('1200000'),
        metodePembayaran: 'tunai',
        createdBy: 'admin-001',
        createdByName: 'Admin Sawit',
        createdAt: DateTime.now().subtract(const Duration(days: 6)),
        updatedAt: DateTime.now().subtract(const Duration(days: 6)),
      ),
    ]);
  }

  static void clearDemoData() {
    _demoList.clear();
  }

  PengeluaranRepository([this._client, this._db]);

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

  Future<Map<int, String>> _loadCategoryNameMap() async {
    final map = Map<int, String>.from(_defaultJenisNames);
    final db = _db;
    if (db != null) {
      try {
        final rows = await db.getAllLocalJenisPengeluaran();
        for (final r in rows) {
          map[r.id] = r.nama;
        }
      } catch (_) {}
    }
    return map;
  }

  Pengeluaran _fromLocalRow(
    LocalPengeluaranData row,
    Map<int, String> categoryMap,
  ) {
    return Pengeluaran(
      id: row.id,
      tanggalPengeluaran: row.tanggalPengeluaran,
      jenisPengeluaranId: row.jenisPengeluaranId,
      jenisPengeluaranNama:
          categoryMap[row.jenisPengeluaranId] ?? 'Operasional',
      keterangan: row.keterangan,
      nominal: Decimal.tryParse(row.nominal) ?? Decimal.zero,
      metodePembayaran: row.metodePembayaran,
      createdBy: row.createdBy,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  LocalPengeluaranCompanion _toLocalCompanion(
    Pengeluaran p, {
    required bool isSynced,
  }) {
    return LocalPengeluaranCompanion(
      id: Value(p.id),
      tanggalPengeluaran: Value(p.tanggalPengeluaran),
      jenisPengeluaranId: Value(p.jenisPengeluaranId),
      keterangan: Value(p.keterangan),
      nominal: Value(p.nominal.toString()),
      metodePembayaran: Value(p.metodePembayaran),
      createdBy: Value(p.createdBy),
      createdAt: Value(p.createdAt ?? DateTime.now()),
      updatedAt: Value(p.updatedAt ?? DateTime.now()),
      deletedAt: const Value(null),
      isSynced: Value(isSynced),
      localUpdatedAt: Value(DateTime.now()),
    );
  }

  PaginatedResult<Pengeluaran> _applyLocalFiltersAndPaginate(
    List<Pengeluaran> source, {
    DateTime? startDate,
    DateTime? endDate,
    int? jenisPengeluaranId,
    String? metodePembayaran,
    int page = 1,
    int pageSize = 20,
  }) {
    var filtered = List<Pengeluaran>.from(source);

    if (startDate != null) {
      final startBoundary =
          DateTime(startDate.year, startDate.month, startDate.day);
      filtered = filtered.where((p) {
        final d = DateTime(
          p.tanggalPengeluaran.year,
          p.tanggalPengeluaran.month,
          p.tanggalPengeluaran.day,
        );
        return !d.isBefore(startBoundary);
      }).toList();
    }

    if (endDate != null) {
      final endBoundary = DateTime(endDate.year, endDate.month, endDate.day);
      filtered = filtered.where((p) {
        final d = DateTime(
          p.tanggalPengeluaran.year,
          p.tanggalPengeluaran.month,
          p.tanggalPengeluaran.day,
        );
        return !d.isAfter(endBoundary);
      }).toList();
    }

    if (jenisPengeluaranId != null && jenisPengeluaranId > 0) {
      filtered = filtered
          .where((p) => p.jenisPengeluaranId == jenisPengeluaranId)
          .toList();
    }

    if (metodePembayaran != null &&
        metodePembayaran.isNotEmpty &&
        metodePembayaran != 'semua') {
      filtered = filtered
          .where((p) => p.metodePembayaran == metodePembayaran)
          .toList();
    }

    filtered.sort(
      (a, b) => b.tanggalPengeluaran.compareTo(a.tanggalPengeluaran),
    );

    final totalCount = filtered.length;
    final startIndex = (page - 1) * pageSize;
    final endIndex = (startIndex + pageSize) > totalCount
        ? totalCount
        : startIndex + pageSize;

    final items = startIndex < totalCount
        ? filtered.sublist(startIndex, endIndex)
        : <Pengeluaran>[];

    return PaginatedResult<Pengeluaran>(
      items: items,
      totalCount: totalCount,
      page: page,
      pageSize: pageSize,
    );
  }

  Future<void> _ensureDemoLoadedFromDrift() async {
    final db = _db;
    if (db == null) return;
    try {
      final localRows = await db.getActiveLocalPengeluaran();
      final categoryMap = await _loadCategoryNameMap();
      final existingIds = _demoList.map((e) => e.id).toSet();
      for (final row in localRows) {
        if (!existingIds.contains(row.id)) {
          _demoList.add(_fromLocalRow(row, categoryMap));
        }
      }
    } catch (_) {}
  }

  /// Mengambil daftar pengeluaran terpaginasi dengan filter periode, kategori, dan metode pembayaran
  Future<PaginatedResult<Pengeluaran>> fetchPengeluaran({
    DateTime? startDate,
    DateTime? endDate,
    int? jenisPengeluaranId,
    String? metodePembayaran,
    int page = 1,
    int pageSize = 20,
  }) async {
    if (isDemoMode) {
      await _ensureDemoLoadedFromDrift();
      await Future.delayed(const Duration(milliseconds: 150));
      return _applyLocalFiltersAndPaginate(
        _demoList,
        startDate: startDate,
        endDate: endDate,
        jenisPengeluaranId: jenisPengeluaranId,
        metodePembayaran: metodePembayaran,
        page: page,
        pageSize: pageSize,
      );
    }

    try {
      var countQuery = _client!.from('pengeluaran').select('id');
      if (startDate != null) {
        countQuery = countQuery.gte(
          'tanggal_pengeluaran',
          startDate.toIso8601String().split('T').first,
        );
      }
      if (endDate != null) {
        countQuery = countQuery.lte(
          'tanggal_pengeluaran',
          endDate.toIso8601String().split('T').first,
        );
      }
      if (jenisPengeluaranId != null && jenisPengeluaranId > 0) {
        countQuery = countQuery.eq('jenis_pengeluaran_id', jenisPengeluaranId);
      }
      if (metodePembayaran != null &&
          metodePembayaran.isNotEmpty &&
          metodePembayaran != 'semua') {
        countQuery = countQuery.eq('metode_pembayaran', metodePembayaran);
      }

      final countResponse = await countQuery;
      final totalCount = (countResponse as List).length;

      var query = _client
          .from('pengeluaran')
          .select('*, jenis_pengeluaran(nama)');

      if (startDate != null) {
        query = query.gte(
          'tanggal_pengeluaran',
          startDate.toIso8601String().split('T').first,
        );
      }
      if (endDate != null) {
        query = query.lte(
          'tanggal_pengeluaran',
          endDate.toIso8601String().split('T').first,
        );
      }
      if (jenisPengeluaranId != null && jenisPengeluaranId > 0) {
        query = query.eq('jenis_pengeluaran_id', jenisPengeluaranId);
      }
      if (metodePembayaran != null &&
          metodePembayaran.isNotEmpty &&
          metodePembayaran != 'semua') {
        query = query.eq('metode_pembayaran', metodePembayaran);
      }

      final from = (page - 1) * pageSize;
      final to = from + pageSize - 1;

      final response = await query
          .order('tanggal_pengeluaran', ascending: false)
          .order('created_at', ascending: false)
          .range(from, to);

      final items = (response as List<dynamic>)
          .map((json) => Pengeluaran.fromJson(json as Map<String, dynamic>))
          .toList();

      final db = _db;
      if (db != null) {
        try {
          for (final item in items) {
            final existing = await db.getLocalPengeluaranById(item.id);
            if (existing == null || existing.isSynced) {
              await db.upsertLocalPengeluaran(
                _toLocalCompanion(item, isSynced: true),
              );
            }
          }
        } catch (_) {}
      }

      return PaginatedResult<Pengeluaran>(
        items: items,
        totalCount: totalCount,
        page: page,
        pageSize: pageSize,
      );
    } catch (e) {
      final db = _db;
      if (db != null && e is! AuthException) {
        try {
          final localRows = await db.getActiveLocalPengeluaran();
          final categoryMap = await _loadCategoryNameMap();
          return _applyLocalFiltersAndPaginate(
            localRows.map((r) => _fromLocalRow(r, categoryMap)).toList(),
            startDate: startDate,
            endDate: endDate,
            jenisPengeluaranId: jenisPengeluaranId,
            metodePembayaran: metodePembayaran,
            page: page,
            pageSize: pageSize,
          );
        } catch (_) {}
      }
      throw Exception(AppExceptionHelper.toUserFriendlyMessage(e));
    }
  }

  /// Mengambil semua pengeluaran dalam filter tanpa limit halaman (untuk Export Laporan)
  Future<List<Pengeluaran>> fetchAllPengeluaranForExport({
    DateTime? startDate,
    DateTime? endDate,
    int? jenisPengeluaranId,
    String? metodePembayaran,
  }) async {
    final paginated = await fetchPengeluaran(
      startDate: startDate,
      endDate: endDate,
      jenisPengeluaranId: jenisPengeluaranId,
      metodePembayaran: metodePembayaran,
      page: 1,
      pageSize: 10000,
    );
    return paginated.items;
  }

  /// Tambah catatan pengeluaran baru (Local-first write-through)
  Future<Pengeluaran> createPengeluaran({
    required DateTime tanggal,
    required int jenisPengeluaranId,
    String? keterangan,
    required Decimal nominal,
    String? jenisPengeluaranNama,
    String metodePembayaran = 'tunai',
  }) async {
    if (nominal <= Decimal.zero) {
      throw const FormatException(
          'Nominal pengeluaran harus lebih besar dari Rp 0.');
    }

    final userId = _client?.auth.currentUser?.id;
    final userName =
        _client?.auth.currentUser?.userMetadata?['nama'] as String? ?? 'User';
    final cleanKet =
        keterangan?.trim().isEmpty == true ? null : keterangan?.trim();
    final now = DateTime.now();
    final resolvedCategory = jenisPengeluaranNama ??
        _defaultJenisNames[jenisPengeluaranId] ??
        'Operasional';

    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 150));
      final newId = 'pg-${now.millisecondsSinceEpoch}';
      final created = Pengeluaran(
        id: newId,
        tanggalPengeluaran: tanggal,
        jenisPengeluaranId: jenisPengeluaranId,
        jenisPengeluaranNama: resolvedCategory,
        keterangan: cleanKet,
        nominal: nominal,
        metodePembayaran: metodePembayaran,
        createdBy: userId ?? 'demo-user',
        createdByName: userName,
        createdAt: now,
        updatedAt: now,
      );
      _demoList.insert(0, created);

      final db = _db;
      if (db != null) {
        try {
          await db.upsertLocalPengeluaran(
            _toLocalCompanion(created, isSynced: false),
          );
        } catch (_) {}
      }

      return created;
    }

    final draftId = _generateUuidV4();
    final localDraft = Pengeluaran(
      id: draftId,
      tanggalPengeluaran: tanggal,
      jenisPengeluaranId: jenisPengeluaranId,
      jenisPengeluaranNama: resolvedCategory,
      keterangan: cleanKet,
      nominal: nominal,
      metodePembayaran: metodePembayaran,
      createdBy: userId,
      createdByName: userName,
      createdAt: now,
      updatedAt: now,
    );

    final db = _db;
    if (db != null) {
      try {
        await db.upsertLocalPengeluaran(
          _toLocalCompanion(localDraft, isSynced: false),
        );
      } catch (_) {}
    }

    try {
      final insertData = {
        'id': draftId,
        'tanggal_pengeluaran': tanggal.toIso8601String().split('T').first,
        'jenis_pengeluaran_id': jenisPengeluaranId,
        'nominal': nominal.toString(),
        'metode_pembayaran': metodePembayaran,
        'keterangan': ?cleanKet,
        'created_by': ?userId,
      };

      final response = await _client!
          .from('pengeluaran')
          .insert(insertData)
          .select('*, jenis_pengeluaran(nama)')
          .single();

      final saved = Pengeluaran.fromJson(response);
      if (db != null) {
        try {
          await db.upsertLocalPengeluaran(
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
          await db.hardDeleteLocalPengeluaran(draftId);
        } catch (_) {}
      }
      throw Exception(AppExceptionHelper.toUserFriendlyMessage(e));
    }
  }

  /// Edit catatan pengeluaran (Local-first write-through)
  Future<Pengeluaran> updatePengeluaran(
    String id, {
    required DateTime tanggal,
    required int jenisPengeluaranId,
    String? keterangan,
    required Decimal nominal,
    String? jenisPengeluaranNama,
    String? metodePembayaran,
  }) async {
    if (nominal <= Decimal.zero) {
      throw const FormatException(
          'Nominal pengeluaran harus lebih besar dari Rp 0.');
    }

    final cleanKet =
        keterangan?.trim().isEmpty == true ? null : keterangan?.trim();
    final now = DateTime.now();

    if (isDemoMode) {
      await _ensureDemoLoadedFromDrift();
      await Future.delayed(const Duration(milliseconds: 150));
      final idx = _demoList.indexWhere((p) => p.id == id);
      if (idx == -1) {
        throw const FormatException('Data pengeluaran tidak ditemukan.');
      }
      final current = _demoList[idx];
      final updated = current.copyWith(
        tanggalPengeluaran: tanggal,
        jenisPengeluaranId: jenisPengeluaranId,
        jenisPengeluaranNama:
            jenisPengeluaranNama ?? current.jenisPengeluaranNama,
        keterangan: cleanKet,
        nominal: nominal,
        metodePembayaran: metodePembayaran ?? current.metodePembayaran,
        updatedAt: now,
      );
      _demoList[idx] = updated;

      final db = _db;
      if (db != null) {
        try {
          await db.upsertLocalPengeluaran(
            _toLocalCompanion(updated, isSynced: false),
          );
        } catch (_) {}
      }

      return updated;
    }

    final db = _db;
    Pengeluaran? localUpdated;
    if (db != null) {
      try {
        final existing = await db.getLocalPengirimanById(id);
        final prev = await db.getLocalPengeluaranById(id);
        final _ = existing;
        localUpdated = Pengeluaran(
          id: id,
          tanggalPengeluaran: tanggal,
          jenisPengeluaranId: jenisPengeluaranId,
          jenisPengeluaranNama:
              jenisPengeluaranNama ?? _defaultJenisNames[jenisPengeluaranId],
          keterangan: cleanKet,
          nominal: nominal,
          metodePembayaran:
              metodePembayaran ?? prev?.metodePembayaran ?? 'tunai',
          createdBy: prev?.createdBy,
          createdAt: prev?.createdAt ?? now,
          updatedAt: now,
        );
        await db.upsertLocalPengeluaran(
          _toLocalCompanion(localUpdated, isSynced: false),
        );
      } catch (_) {}
    }

    try {
      final updateData = {
        'tanggal_pengeluaran': tanggal.toIso8601String().split('T').first,
        'jenis_pengeluaran_id': jenisPengeluaranId,
        'nominal': nominal.toString(),
        'keterangan': cleanKet,
        'metode_pembayaran': ?metodePembayaran,
        'updated_at': now.toIso8601String(),
      };

      final response = await _client!
          .from('pengeluaran')
          .update(updateData)
          .eq('id', id)
          .select('*, jenis_pengeluaran(nama)')
          .single();

      final saved = Pengeluaran.fromJson(response);
      if (db != null) {
        try {
          await db.upsertLocalPengeluaran(
            _toLocalCompanion(saved, isSynced: true),
          );
        } catch (_) {}
      }
      return saved;
    } catch (e) {
      if (e is! PostgrestException && localUpdated != null) {
        return localUpdated;
      }
      throw Exception(AppExceptionHelper.toUserFriendlyMessage(e));
    }
  }

  /// Hapus fisik catatan pengeluaran (FR-9.3, dengan tombstone offline sync)
  Future<void> deletePengeluaran(String id) async {
    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 100));
      _demoList.removeWhere((p) => p.id == id);
      final db = _db;
      if (db != null) {
        try {
          await db.hardDeleteLocalPengeluaran(id);
        } catch (_) {}
      }
      return;
    }

    final db = _db;
    if (db != null) {
      try {
        await db.softDeleteLocalPengeluaran(id);
      } catch (_) {}
    }

    try {
      await _client!.from('pengeluaran').delete().eq('id', id);
      if (db != null) {
        try {
          await db.hardDeleteLocalPengeluaran(id);
        } catch (_) {}
      }
    } catch (e) {
      if (e is! PostgrestException && db != null) {
        return;
      }
      throw Exception(AppExceptionHelper.toUserFriendlyMessage(e));
    }
  }
}

final pengeluaranRepositoryProvider = Provider<PengeluaranRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  final db = ref.watch(appDatabaseProvider);
  return PengeluaranRepository(client, db);
});
