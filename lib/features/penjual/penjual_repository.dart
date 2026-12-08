import 'dart:math';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/database/app_database.dart';
import '../../core/supabase_client.dart';
import '../../core/utils/app_exception_helper.dart';
import '../../models/penjual.dart';

/// Repository untuk mengelola data master penjual (tabel `public.penjual`).
/// Mendukung offline-first Drift v3 (`LocalPenjual`) + sinkronisasi Supabase PostgREST.
class PenjualRepository {
  final SupabaseClient? _client;
  final AppDatabase? _db;

  static final List<Penjual> _demoList = [];

  static void seedDemoDataForTesting() {
    _demoList.clear();
    _demoList.addAll([
      Penjual(
        id: 'p-001',
        nama: 'Haji Sukirman (Koperasi Sawit Makmur)',
        noTelepon: '081234567890',
        alamat: 'Desa Sawit Makmur RT 02 / RW 01',
        catatan: 'Petani plasma kebun inti blok A',
        isActive: true,
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
        updatedAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
      Penjual(
        id: 'p-002',
        nama: 'Pak Joko Sutrisno',
        noTelepon: '085298765432',
        alamat: 'Kebun Mandiri KM 14',
        catatan: 'Hasil panen TBS besar',
        isActive: true,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        updatedAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      Penjual(
        id: 'p-003',
        nama: 'Bapak Ahmad Fadli',
        noTelepon: '082111223344',
        alamat: 'Dusun Harapan Baru',
        catatan: 'Petani swadaya',
        isActive: false,
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
        updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ]);
  }

  static void clearDemoData() {
    _demoList.clear();
  }

  PenjualRepository(this._client, [this._db]);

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

  Penjual _fromLocalRow(LocalPenjualData row) {
    return Penjual(
      id: row.id,
      nama: row.nama,
      noTelepon: row.noTelepon,
      alamat: row.alamat,
      catatan: row.catatan,
      isActive: row.isActive,
      createdBy: row.createdBy,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  LocalPenjualCompanion _toLocalCompanion(
    Penjual penjual, {
    required bool isSynced,
  }) {
    return LocalPenjualCompanion(
      id: Value(penjual.id),
      nama: Value(penjual.nama),
      noTelepon: Value(penjual.noTelepon),
      alamat: Value(penjual.alamat),
      catatan: Value(penjual.catatan),
      isActive: Value(penjual.isActive),
      createdBy: Value(penjual.createdBy),
      createdAt: Value(penjual.createdAt),
      updatedAt: Value(penjual.updatedAt),
      isSynced: Value(isSynced),
      localUpdatedAt: Value(DateTime.now()),
    );
  }

  List<Penjual> _applyLocalFilters(
    List<Penjual> source, {
    String? searchQuery,
    bool includeInactive = false,
  }) {
    var list = List<Penjual>.from(source);

    if (!includeInactive) {
      list = list.where((p) => p.isActive).toList();
    }

    if (searchQuery != null && searchQuery.trim().isNotEmpty) {
      final query = searchQuery.trim().toLowerCase();
      list = list
          .where((p) =>
              p.nama.toLowerCase().contains(query) ||
              (p.noTelepon != null &&
                  p.noTelepon!.toLowerCase().contains(query)))
          .toList();
    }

    list.sort((a, b) => a.nama.toLowerCase().compareTo(b.nama.toLowerCase()));
    return list;
  }

  Future<void> _ensureDemoLoadedFromDrift() async {
    final db = _db;
    if (db == null) return;
    try {
      final localList = await db.getAllLocalPenjual(includeInactive: true);
      final existingIds = _demoList.map((p) => p.id).toSet();
      for (final lp in localList) {
        if (!existingIds.contains(lp.id)) {
          _demoList.add(_fromLocalRow(lp));
        }
      }
    } catch (_) {}
  }

  /// Mengambil daftar penjual dengan pencarian nama/telepon dan filter status aktif
  Future<List<Penjual>> getPenjualList({
    String? searchQuery,
    bool includeInactive = false,
  }) async {
    if (isDemoMode) {
      await _ensureDemoLoadedFromDrift();
      await Future.delayed(const Duration(milliseconds: 150));
      return _applyLocalFilters(
        _demoList,
        searchQuery: searchQuery,
        includeInactive: includeInactive,
      );
    }

    try {
      var queryBuilder = _client!.from('penjual').select();

      if (!includeInactive) {
        queryBuilder = queryBuilder.eq('is_active', true);
      }

      if (searchQuery != null && searchQuery.trim().isNotEmpty) {
        final q = searchQuery.trim();
        queryBuilder = queryBuilder.or('nama.ilike.%$q%,no_telepon.ilike.%$q%');
      }

      final response = await queryBuilder.order('nama', ascending: true);
      final cloudList = (response as List<dynamic>)
          .map((item) => Penjual.fromJson(item as Map<String, dynamic>))
          .toList();

      final db = _db;
      if (db != null) {
        try {
          for (final p in cloudList) {
            final existing = await db.getLocalPenjualById(p.id);
            if (existing == null || existing.isSynced) {
              await db.upsertLocalPenjual(_toLocalCompanion(p, isSynced: true));
            }
          }
        } catch (_) {}
      }

      return cloudList;
    } catch (e) {
      final db = _db;
      if (db != null && e is! AuthException) {
        try {
          final localRows = await db.getAllLocalPenjual(
            includeInactive: includeInactive,
          );
          return _applyLocalFilters(
            localRows.map(_fromLocalRow).toList(),
            searchQuery: searchQuery,
            includeInactive: includeInactive,
          );
        } catch (_) {}
      }
      throw Exception(
        'Gagal memuat data penjual: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  /// Tambah data penjual baru (Local-first write-through)
  Future<Penjual> createPenjual({
    required String nama,
    String? noTelepon,
    String? alamat,
    String? catatan,
    String? createdBy,
  }) async {
    final cleanNama = nama.trim();
    if (cleanNama.isEmpty) {
      throw Exception('Nama penjual tidak boleh kosong.');
    }

    final cleanTelp =
        noTelepon?.trim().isEmpty == true ? null : noTelepon?.trim();
    final cleanAlamat =
        alamat?.trim().isEmpty == true ? null : alamat?.trim();
    final cleanCatatan =
        catatan?.trim().isEmpty == true ? null : catatan?.trim();
    final now = DateTime.now();

    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 200));
      final newId = 'p-demo-${now.millisecondsSinceEpoch}';
      final newPenjual = Penjual(
        id: newId,
        nama: cleanNama,
        noTelepon: cleanTelp,
        alamat: cleanAlamat,
        catatan: cleanCatatan,
        isActive: true,
        createdBy: createdBy ?? 'demo-user-id-12345',
        createdAt: now,
        updatedAt: now,
      );
      _demoList.insert(0, newPenjual);

      final db = _db;
      if (db != null) {
        try {
          await db.upsertLocalPenjual(
            _toLocalCompanion(newPenjual, isSynced: false),
          );
        } catch (_) {}
      }

      return newPenjual;
    }

    final draftId = _generateUuidV4();
    final localDraft = Penjual(
      id: draftId,
      nama: cleanNama,
      noTelepon: cleanTelp,
      alamat: cleanAlamat,
      catatan: cleanCatatan,
      isActive: true,
      createdBy: createdBy,
      createdAt: now,
      updatedAt: now,
    );

    final db = _db;
    if (db != null) {
      try {
        await db.upsertLocalPenjual(
          _toLocalCompanion(localDraft, isSynced: false),
        );
      } catch (_) {}
    }

    try {
      final insertData = {
        'id': draftId,
        'nama': cleanNama,
        'no_telepon': cleanTelp,
        'alamat': cleanAlamat,
        'catatan': cleanCatatan,
        'is_active': true,
        'created_by': ?createdBy,
      };

      final response =
          await _client!.from('penjual').insert(insertData).select().single();
      final saved = Penjual.fromJson(response);

      if (db != null) {
        try {
          await db.upsertLocalPenjual(_toLocalCompanion(saved, isSynced: true));
        } catch (_) {}
      }

      return saved;
    } catch (e) {
      if (e is! PostgrestException && db != null) {
        return localDraft;
      }
      if (db != null) {
        try {
          await (db.delete(db.localPenjual)..where((t) => t.id.equals(draftId)))
              .go();
        } catch (_) {}
      }
      throw Exception(
        'Gagal menyimpan penjual baru: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  /// Ubah data penjual (Local-first write-through)
  Future<Penjual> updatePenjual({
    required String id,
    required String nama,
    String? noTelepon,
    String? alamat,
    String? catatan,
  }) async {
    final cleanNama = nama.trim();
    if (cleanNama.isEmpty) {
      throw Exception('Nama penjual tidak boleh kosong.');
    }

    final cleanTelp =
        noTelepon?.trim().isEmpty == true ? null : noTelepon?.trim();
    final cleanAlamat =
        alamat?.trim().isEmpty == true ? null : alamat?.trim();
    final cleanCatatan =
        catatan?.trim().isEmpty == true ? null : catatan?.trim();
    final now = DateTime.now();

    if (isDemoMode) {
      await _ensureDemoLoadedFromDrift();
      await Future.delayed(const Duration(milliseconds: 300));
      final index = _demoList.indexWhere((p) => p.id == id);
      if (index == -1) throw Exception('Penjual tidak ditemukan.');

      final current = _demoList[index];
      final updated = Penjual(
        id: current.id,
        nama: cleanNama,
        noTelepon: cleanTelp,
        alamat: cleanAlamat,
        catatan: cleanCatatan,
        isActive: current.isActive,
        createdBy: current.createdBy,
        createdAt: current.createdAt,
        updatedAt: now,
      );
      _demoList[index] = updated;

      final db = _db;
      if (db != null) {
        try {
          await db.upsertLocalPenjual(
            _toLocalCompanion(updated, isSynced: false),
          );
        } catch (_) {}
      }

      return updated;
    }

    final db = _db;
    Penjual? localUpdated;
    if (db != null) {
      try {
        final existing = await db.getLocalPenjualById(id);
        localUpdated = Penjual(
          id: id,
          nama: cleanNama,
          noTelepon: cleanTelp,
          alamat: cleanAlamat,
          catatan: cleanCatatan,
          isActive: existing?.isActive ?? true,
          createdBy: existing?.createdBy,
          createdAt: existing?.createdAt ?? now,
          updatedAt: now,
        );
        await db.upsertLocalPenjual(
          _toLocalCompanion(localUpdated, isSynced: false),
        );
      } catch (_) {}
    }

    try {
      final updateData = {
        'nama': cleanNama,
        'no_telepon': cleanTelp,
        'alamat': cleanAlamat,
        'catatan': cleanCatatan,
        'updated_at': now.toIso8601String(),
      };

      final response = await _client!
          .from('penjual')
          .update(updateData)
          .eq('id', id)
          .select()
          .single();
      final saved = Penjual.fromJson(response);

      if (db != null) {
        try {
          await db.upsertLocalPenjual(_toLocalCompanion(saved, isSynced: true));
        } catch (_) {}
      }

      return saved;
    } catch (e) {
      if (e is! PostgrestException && localUpdated != null) {
        return localUpdated;
      }
      throw Exception(
        'Gagal memperbarui data penjual: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  /// Soft delete: Mengubah status aktif penjual (is_active = true / false)
  Future<void> toggleActiveStatus(String id, bool currentStatus) async {
    final newStatus = !currentStatus;
    final now = DateTime.now();

    if (isDemoMode) {
      await _ensureDemoLoadedFromDrift();
      await Future.delayed(const Duration(milliseconds: 300));
      final index = _demoList.indexWhere((p) => p.id == id);
      if (index != -1) {
        final updated = _demoList[index].copyWith(
          isActive: newStatus,
          updatedAt: now,
        );
        _demoList[index] = updated;
        final db = _db;
        if (db != null) {
          try {
            await db.upsertLocalPenjual(
              _toLocalCompanion(updated, isSynced: false),
            );
          } catch (_) {}
        }
      }
      return;
    }

    final db = _db;
    if (db != null) {
      try {
        await (db.update(db.localPenjual)..where((p) => p.id.equals(id))).write(
          LocalPenjualCompanion(
            isActive: Value(newStatus),
            updatedAt: Value(now),
            localUpdatedAt: Value(now),
            isSynced: const Value(false),
          ),
        );
      } catch (_) {}
    }

    try {
      await _client!.from('penjual').update({
        'is_active': newStatus,
        'updated_at': now.toIso8601String(),
      }).eq('id', id);

      if (db != null) {
        try {
          await db.markPenjualSynced(id);
        } catch (_) {}
      }
    } catch (e) {
      if (e is! PostgrestException && db != null) {
        return;
      }
      throw Exception(
        'Gagal mengubah status penjual: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }
}

final penjualRepositoryProvider = Provider<PenjualRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  final db = ref.watch(appDatabaseProvider);
  return PenjualRepository(client, db);
});
