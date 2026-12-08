import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/database/app_database.dart';
import '../../core/supabase_client.dart';
import '../../models/jenis_buah.dart';

/// Repository untuk membaca master jenis buah (tabel `public.jenis_buah`).
class JenisBuahRepository {
  final SupabaseClient? _client;
  final AppDatabase? _db;

  // Master jenis buah bawaan untuk mode offline/demo
  static const List<JenisBuah> _defaultList = [
    JenisBuah(id: 1, kode: 'TB', nama: 'Tandan Besar', isActive: true),
    JenisBuah(id: 2, kode: 'TK', nama: 'Tandan Kecil', isActive: true),
    JenisBuah(id: 3, kode: 'BR', nama: 'Berondolan', isActive: true),
  ];

  JenisBuahRepository(this._client, [this._db]);

  bool get isDemoMode => !SupabaseConfig.isConfigured || _client == null;

  /// Mengambil daftar master jenis buah yang aktif
  Future<List<JenisBuah>> getActiveJenisBuah() async {
    if (isDemoMode) {
      if (_db != null) {
        try {
          final localRows = await _db.getAllLocalJenisBuah(activeOnly: true);
          if (localRows.isNotEmpty) {
            return localRows
                .map(
                  (row) => JenisBuah(
                    id: row.id,
                    kode: row.kode,
                    nama: row.nama,
                    isActive: row.isActive,
                  ),
                )
                .toList();
          }
        } catch (_) {}
      }
      return _defaultList.where((item) => item.isActive).toList();
    }

    try {
      final response = await _client!
          .from('jenis_buah')
          .select()
          .eq('is_active', true)
          .order('id', ascending: true);

      final list = (response as List<dynamic>)
          .map((json) => JenisBuah.fromJson(json as Map<String, dynamic>))
          .toList();

      if (_db != null) {
        final now = DateTime.now();
        for (final item in list) {
          try {
            await _db.upsertLocalJenisBuah(
              LocalJenisBuahCompanion(
                id: Value(item.id),
                kode: Value(item.kode),
                nama: Value(item.nama),
                isActive: Value(item.isActive),
                isSynced: const Value(true),
                localUpdatedAt: Value(now),
              ),
            );
          } catch (_) {}
        }
      }

      return list;
    } catch (e) {
      if (_db != null) {
        try {
          final localRows = await _db.getAllLocalJenisBuah(activeOnly: true);
          if (localRows.isNotEmpty) {
            return localRows
                .map(
                  (row) => JenisBuah(
                    id: row.id,
                    kode: row.kode,
                    nama: row.nama,
                    isActive: row.isActive,
                  ),
                )
                .toList();
          }
        } catch (_) {}
      }
      // Fallback ke list bawaan jika ada gangguan jaringan
      return _defaultList.where((item) => item.isActive).toList();
    }
  }
}

final jenisBuahRepositoryProvider = Provider<JenisBuahRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  final db = ref.watch(appDatabaseProvider);
  return JenisBuahRepository(client, db);
});

final activeJenisBuahProvider = FutureProvider<List<JenisBuah>>((ref) async {
  final repo = ref.watch(jenisBuahRepositoryProvider);
  return repo.getActiveJenisBuah();
});
