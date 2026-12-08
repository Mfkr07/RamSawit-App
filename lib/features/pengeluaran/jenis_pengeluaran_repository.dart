import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/database/app_database.dart';
import '../../core/supabase_client.dart';
import '../../core/utils/app_exception_helper.dart';
import '../../models/jenis_pengeluaran.dart';

/// Repository untuk mengelola master kategori pengeluaran (`public.jenis_pengeluaran`).
/// Mendukung cache & offline fallback Drift v3 (`LocalJenisPengeluaran`).
class JenisPengeluaranRepository {
  final SupabaseClient? _client;
  final AppDatabase? _db;

  static final List<JenisPengeluaran> _demoList = [
    const JenisPengeluaran(id: 1, nama: 'BBM/Transportasi', isActive: true),
    const JenisPengeluaran(id: 2, nama: 'Gaji/Upah', isActive: true),
    const JenisPengeluaran(id: 3, nama: 'Perawatan Kendaraan', isActive: true),
    const JenisPengeluaran(id: 4, nama: 'Operasional Kantor', isActive: true),
    const JenisPengeluaran(id: 5, nama: 'Lain-lain', isActive: true),
  ];

  JenisPengeluaranRepository(this._client, [this._db]);

  bool get isDemoMode => !SupabaseConfig.isConfigured || _client == null;

  JenisPengeluaran _fromLocalRow(LocalJenisPengeluaranData row) {
    return JenisPengeluaran(
      id: row.id,
      nama: row.nama,
      isActive: row.isActive,
    );
  }

  /// Mengambil daftar kategori pengeluaran
  Future<List<JenisPengeluaran>> fetchJenisPengeluaran({
    bool onlyActive = false,
  }) async {
    if (isDemoMode) {
      final db = _db;
      if (db != null) {
        try {
          final localRows = await db.getAllLocalJenisPengeluaran(
            activeOnly: onlyActive,
          );
          if (localRows.isNotEmpty) {
            final list = localRows.map(_fromLocalRow).toList()
              ..sort((a, b) => a.nama.compareTo(b.nama));
            return list;
          }
        } catch (_) {}
      }
      await Future.delayed(const Duration(milliseconds: 100));
      var list = List<JenisPengeluaran>.from(_demoList);
      if (onlyActive) {
        list = list.where((item) => item.isActive).toList();
      }
      list.sort((a, b) => a.nama.compareTo(b.nama));
      return list;
    }

    try {
      var query = _client!.from('jenis_pengeluaran').select();
      if (onlyActive) {
        query = query.eq('is_active', true);
      }
      final response = await query.order('nama');
      final list = (response as List<dynamic>)
          .map((json) => JenisPengeluaran.fromJson(json as Map<String, dynamic>))
          .toList();

      final db = _db;
      if (db != null) {
        try {
          for (final item in list) {
            await db.upsertLocalJenisPengeluaran(
              LocalJenisPengeluaranCompanion(
                id: Value(item.id),
                nama: Value(item.nama),
                isActive: Value(item.isActive),
                isSynced: const Value(true),
                localUpdatedAt: Value(DateTime.now()),
              ),
            );
          }
        } catch (_) {}
      }

      return list;
    } catch (e) {
      final db = _db;
      if (db != null && e is! AuthException) {
        try {
          final localRows = await db.getAllLocalJenisPengeluaran(
            activeOnly: onlyActive,
          );
          if (localRows.isNotEmpty) {
            return localRows.map(_fromLocalRow).toList();
          }
        } catch (_) {}
      }
      throw Exception(AppExceptionHelper.toUserFriendlyMessage(e));
    }
  }

  /// Tambah jenis pengeluaran baru (Khusus Admin)
  Future<JenisPengeluaran> createJenisPengeluaran(String nama) async {
    final cleanNama = nama.trim();
    if (cleanNama.isEmpty) {
      throw const FormatException('Nama kategori pengeluaran tidak boleh kosong.');
    }

    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 150));
      final exists = _demoList.any(
        (e) => e.nama.toLowerCase() == cleanNama.toLowerCase(),
      );
      if (exists) {
        throw const FormatException(
            'Kategori pengeluaran dengan nama tersebut sudah ada.');
      }
      final nextId = _demoList.isEmpty
          ? 1
          : _demoList.map((e) => e.id).reduce((a, b) => a > b ? a : b) + 1;
      final created = JenisPengeluaran(
        id: nextId,
        nama: cleanNama,
        isActive: true,
      );
      _demoList.add(created);

      final db = _db;
      if (db != null) {
        try {
          await db.upsertLocalJenisPengeluaran(
            LocalJenisPengeluaranCompanion(
              id: Value(created.id),
              nama: Value(created.nama),
              isActive: const Value(true),
              isSynced: const Value(false),
              localUpdatedAt: Value(DateTime.now()),
            ),
          );
        } catch (_) {}
      }

      return created;
    }

    try {
      final response = await _client!
          .from('jenis_pengeluaran')
          .insert({'nama': cleanNama, 'is_active': true})
          .select()
          .single();

      final created = JenisPengeluaran.fromJson(response);
      final db = _db;
      if (db != null) {
        try {
          await db.upsertLocalJenisPengeluaran(
            LocalJenisPengeluaranCompanion(
              id: Value(created.id),
              nama: Value(created.nama),
              isActive: Value(created.isActive),
              isSynced: const Value(true),
              localUpdatedAt: Value(DateTime.now()),
            ),
          );
        } catch (_) {}
      }
      return created;
    } catch (e) {
      throw Exception(AppExceptionHelper.toUserFriendlyMessage(e));
    }
  }

  /// Ubah nama atau toggle aktif/nonaktif jenis pengeluaran (Khusus Admin, Soft-delete)
  Future<JenisPengeluaran> updateJenisPengeluaran(
    int id, {
    String? nama,
    bool? isActive,
  }) async {
    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 150));
      final idx = _demoList.indexWhere((e) => e.id == id);
      if (idx == -1) {
        throw const FormatException('Kategori pengeluaran tidak ditemukan.');
      }
      final current = _demoList[idx];
      final updated = current.copyWith(
        nama: nama?.trim().isNotEmpty == true ? nama!.trim() : current.nama,
        isActive: isActive ?? current.isActive,
      );
      _demoList[idx] = updated;

      final db = _db;
      if (db != null) {
        try {
          await db.upsertLocalJenisPengeluaran(
            LocalJenisPengeluaranCompanion(
              id: Value(updated.id),
              nama: Value(updated.nama),
              isActive: Value(updated.isActive),
              isSynced: const Value(false),
              localUpdatedAt: Value(DateTime.now()),
            ),
          );
        } catch (_) {}
      }

      return updated;
    }

    try {
      final updateData = <String, dynamic>{};
      if (nama != null && nama.trim().isNotEmpty) {
        updateData['nama'] = nama.trim();
      }
      if (isActive != null) {
        updateData['is_active'] = isActive;
      }

      if (updateData.isEmpty) {
        final current = await _client!
            .from('jenis_pengeluaran')
            .select()
            .eq('id', id)
            .single();
        return JenisPengeluaran.fromJson(current);
      }

      final response = await _client!
          .from('jenis_pengeluaran')
          .update(updateData)
          .eq('id', id)
          .select()
          .single();

      final updated = JenisPengeluaran.fromJson(response);
      final db = _db;
      if (db != null) {
        try {
          await db.upsertLocalJenisPengeluaran(
            LocalJenisPengeluaranCompanion(
              id: Value(updated.id),
              nama: Value(updated.nama),
              isActive: Value(updated.isActive),
              isSynced: const Value(true),
              localUpdatedAt: Value(DateTime.now()),
            ),
          );
        } catch (_) {}
      }
      return updated;
    } catch (e) {
      throw Exception(AppExceptionHelper.toUserFriendlyMessage(e));
    }
  }
}

final jenisPengeluaranRepositoryProvider =
    Provider<JenisPengeluaranRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  final db = ref.watch(appDatabaseProvider);
  return JenisPengeluaranRepository(client, db);
});
