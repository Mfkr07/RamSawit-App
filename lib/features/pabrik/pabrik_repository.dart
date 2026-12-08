import 'dart:math';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/database/app_database.dart';
import '../../core/supabase_client.dart';
import '../../core/utils/app_exception_helper.dart';
import '../../models/pabrik.dart';

/// Repository untuk mengelola master data pabrik tujuan (tabel `public.pabrik`).
/// Mendukung offline-first Drift v3 (`LocalPabrik`) + sinkronisasi Supabase PostgREST.
class PabrikRepository {
  final SupabaseClient? _client;
  final AppDatabase? _db;

  // In-memory data pabrik untuk demo lokal jika remote Supabase belum terhubung
  static final List<Pabrik> _demoList = [];
  static List<Pabrik> get demoList => _demoList;

  static void seedDemoDataForTesting() {
    _demoList.clear();
    _demoList.addAll([
      Pabrik(
        id: 'pb-001',
        nama: 'PT Sawit Inti Riau',
        alamat: 'Jl. Raya Lintas Timur KM 45, Pelalawan',
        kontak: '08117654321 (Bpk. Hendra - Bagian Timbangan)',
        isActive: true,
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
        updatedAt: DateTime.now().subtract(const Duration(days: 20)),
      ),
      Pabrik(
        id: 'pb-002',
        nama: 'PT Agro Palindo Sejahtera',
        alamat: 'Kawasan Industri Sawit Blok C2, Siak',
        kontak: '08129871234 (Ibu Dewi - Kasir PKS)',
        isActive: true,
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        updatedAt: DateTime.now().subtract(const Duration(days: 15)),
      ),
      Pabrik(
        id: 'pb-003',
        nama: 'PKS Makmur Sentosa',
        alamat: 'Desa Lubuk Dalam KM 12',
        kontak: '081377889900',
        isActive: false,
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
    ]);
  }

  static void clearDemoData() {
    _demoList.clear();
  }

  PabrikRepository([this._client, this._db]);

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

  Pabrik _fromLocalRow(LocalPabrikData row) {
    return Pabrik(
      id: row.id,
      nama: row.nama,
      alamat: row.alamat,
      kontak: row.kontak,
      isActive: row.isActive,
      createdBy: row.createdBy,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  LocalPabrikCompanion _toLocalCompanion(
    Pabrik pabrik, {
    required bool isSynced,
  }) {
    return LocalPabrikCompanion(
      id: Value(pabrik.id),
      nama: Value(pabrik.nama),
      alamat: Value(pabrik.alamat),
      kontak: Value(pabrik.kontak),
      isActive: Value(pabrik.isActive),
      createdBy: Value(pabrik.createdBy),
      createdAt: Value(pabrik.createdAt),
      updatedAt: Value(pabrik.updatedAt),
      isSynced: Value(isSynced),
      localUpdatedAt: Value(DateTime.now()),
    );
  }

  List<Pabrik> _applyLocalFilters(
    List<Pabrik> source, {
    String? searchQuery,
    bool includeInactive = false,
  }) {
    var list = List<Pabrik>.from(source);

    if (!includeInactive) {
      list = list.where((p) => p.isActive).toList();
    }

    if (searchQuery != null && searchQuery.trim().isNotEmpty) {
      final query = searchQuery.trim().toLowerCase();
      list = list
          .where((p) =>
              p.nama.toLowerCase().contains(query) ||
              (p.alamat != null && p.alamat!.toLowerCase().contains(query)) ||
              (p.kontak != null && p.kontak!.toLowerCase().contains(query)))
          .toList();
    }

    list.sort((a, b) => a.nama.toLowerCase().compareTo(b.nama.toLowerCase()));
    return list;
  }

  Future<void> _ensureDemoLoadedFromDrift() async {
    final db = _db;
    if (db == null) return;
    try {
      final localRows = await db.getAllLocalPabrik(includeInactive: true);
      if (_demoList.isEmpty) {
        for (final row in localRows) {
          _demoList.add(_fromLocalRow(row));
        }
      } else {
        final existingIds = _demoList.map((p) => p.id).toSet();
        for (final row in localRows) {
          if (!existingIds.contains(row.id)) {
            _demoList.add(_fromLocalRow(row));
          }
        }
      }
    } catch (_) {}
  }

  /// Mengambil daftar pabrik dengan pencarian nama/alamat/kontak dan filter status aktif
  Future<List<Pabrik>> getPabrikList({
    String? searchQuery,
    bool includeInactive = false,
  }) async {
    if (isDemoMode) {
      await _ensureDemoLoadedFromDrift();
      await Future.delayed(const Duration(milliseconds: 250));
      return _applyLocalFilters(
        _demoList,
        searchQuery: searchQuery,
        includeInactive: includeInactive,
      );
    }

    try {
      var queryBuilder = _client!.from('pabrik').select();

      if (!includeInactive) {
        queryBuilder = queryBuilder.eq('is_active', true);
      }

      if (searchQuery != null && searchQuery.trim().isNotEmpty) {
        final q = searchQuery.trim();
        queryBuilder = queryBuilder
            .or('nama.ilike.%$q%,alamat.ilike.%$q%,kontak.ilike.%$q%');
      }

      final response = await queryBuilder.order('nama', ascending: true);
      final cloudList = (response as List<dynamic>)
          .map((item) => Pabrik.fromJson(item as Map<String, dynamic>))
          .toList();

      final db = _db;
      if (db != null) {
        try {
          for (final p in cloudList) {
            final localExisting = await db.getLocalPabrikById(p.id);
            if (localExisting == null || localExisting.isSynced) {
              await db.upsertLocalPabrik(_toLocalCompanion(p, isSynced: true));
            }
          }
        } catch (_) {}
      }

      return cloudList;
    } catch (e) {
      final db = _db;
      if (db != null) {
        try {
          final localRows = await db.getAllLocalPabrik(
            includeInactive: includeInactive,
          );
          final localList = localRows.map(_fromLocalRow).toList();
          return _applyLocalFilters(
            localList,
            searchQuery: searchQuery,
            includeInactive: includeInactive,
          );
        } catch (_) {}
      }
      throw Exception(
        'Gagal memuat data pabrik: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  /// Tambah data pabrik baru (Local-first write-through)
  Future<Pabrik> createPabrik({
    required String nama,
    String? alamat,
    String? kontak,
    String? createdBy,
  }) async {
    final cleanNama = nama.trim();
    if (cleanNama.isEmpty) {
      throw Exception('Nama pabrik tidak boleh kosong.');
    }

    final cleanAlamat =
        alamat?.trim().isEmpty == true ? null : alamat?.trim();
    final cleanKontak =
        kontak?.trim().isEmpty == true ? null : kontak?.trim();
    final now = DateTime.now();

    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 300));
      final newPabrik = Pabrik(
        id: 'pb-demo-${now.millisecondsSinceEpoch}',
        nama: cleanNama,
        alamat: cleanAlamat,
        kontak: cleanKontak,
        isActive: true,
        createdBy: createdBy ?? 'demo-user-id-12345',
        createdAt: now,
        updatedAt: now,
      );
      _demoList.insert(0, newPabrik);

      final db = _db;
      if (db != null) {
        try {
          await db.upsertLocalPabrik(
            _toLocalCompanion(newPabrik, isSynced: false),
          );
        } catch (_) {}
      }

      return newPabrik;
    }

    final draftId = _generateUuidV4();
    final localDraft = Pabrik(
      id: draftId,
      nama: cleanNama,
      alamat: cleanAlamat,
      kontak: cleanKontak,
      isActive: true,
      createdBy: createdBy,
      createdAt: now,
      updatedAt: now,
    );

    final db = _db;
    if (db != null) {
      try {
        await db.upsertLocalPabrik(
          _toLocalCompanion(localDraft, isSynced: false),
        );
      } catch (_) {}
    }

    try {
      final insertData = {
        'id': draftId,
        'nama': cleanNama,
        'alamat': cleanAlamat,
        'kontak': cleanKontak,
        'is_active': true,
        'created_by': ?createdBy,
      };

      final response =
          await _client!.from('pabrik').insert(insertData).select().single();
      final saved = Pabrik.fromJson(response);

      if (db != null) {
        try {
          await db.upsertLocalPabrik(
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
          await (db.delete(db.localPabrik)..where((t) => t.id.equals(draftId)))
              .go();
        } catch (_) {}
      }
      throw Exception(
        'Gagal menyimpan pabrik baru: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  /// Ubah data pabrik (Local-first write-through)
  Future<Pabrik> updatePabrik({
    required String id,
    required String nama,
    String? alamat,
    String? kontak,
  }) async {
    final cleanNama = nama.trim();
    if (cleanNama.isEmpty) {
      throw Exception('Nama pabrik tidak boleh kosong.');
    }

    final cleanAlamat =
        alamat?.trim().isEmpty == true ? null : alamat?.trim();
    final cleanKontak =
        kontak?.trim().isEmpty == true ? null : kontak?.trim();
    final now = DateTime.now();

    if (isDemoMode) {
      await _ensureDemoLoadedFromDrift();
      await Future.delayed(const Duration(milliseconds: 250));
      final index = _demoList.indexWhere((p) => p.id == id);
      if (index == -1) throw Exception('Pabrik tidak ditemukan.');

      final current = _demoList[index];
      final updated = Pabrik(
        id: current.id,
        nama: cleanNama,
        alamat: cleanAlamat,
        kontak: cleanKontak,
        isActive: current.isActive,
        createdBy: current.createdBy,
        createdAt: current.createdAt,
        updatedAt: now,
      );
      _demoList[index] = updated;

      final db = _db;
      if (db != null) {
        try {
          await db.upsertLocalPabrik(
            _toLocalCompanion(updated, isSynced: false),
          );
        } catch (_) {}
      }

      return updated;
    }

    final db = _db;
    Pabrik? localUpdated;
    if (db != null) {
      try {
        final existing = await db.getLocalPabrikById(id);
        localUpdated = Pabrik(
          id: id,
          nama: cleanNama,
          alamat: cleanAlamat,
          kontak: cleanKontak,
          isActive: existing?.isActive ?? true,
          createdBy: existing?.createdBy,
          createdAt: existing?.createdAt ?? now,
          updatedAt: now,
        );
        await db.upsertLocalPabrik(
          _toLocalCompanion(localUpdated, isSynced: false),
        );
      } catch (_) {}
    }

    try {
      final updateData = {
        'nama': cleanNama,
        'alamat': cleanAlamat,
        'kontak': cleanKontak,
        'updated_at': now.toIso8601String(),
      };

      final response = await _client!
          .from('pabrik')
          .update(updateData)
          .eq('id', id)
          .select()
          .single();
      final saved = Pabrik.fromJson(response);

      if (db != null) {
        try {
          await db.upsertLocalPabrik(
            _toLocalCompanion(saved, isSynced: true),
          );
        } catch (_) {}
      }

      return saved;
    } catch (e) {
      if (e is! PostgrestException && localUpdated != null) {
        return localUpdated;
      }
      throw Exception(
        'Gagal memperbarui data pabrik: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }

  /// Soft delete: Mengubah status aktif pabrik (is_active = true / false)
  Future<void> toggleActiveStatus(String id, bool currentStatus) async {
    final newStatus = !currentStatus;
    final now = DateTime.now();

    if (isDemoMode) {
      await _ensureDemoLoadedFromDrift();
      await Future.delayed(const Duration(milliseconds: 200));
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
            await db.upsertLocalPabrik(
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
        await (db.update(db.localPabrik)..where((p) => p.id.equals(id))).write(
          LocalPabrikCompanion(
            isActive: Value(newStatus),
            updatedAt: Value(now),
            localUpdatedAt: Value(now),
            isSynced: const Value(false),
          ),
        );
      } catch (_) {}
    }

    try {
      await _client!.from('pabrik').update({
        'is_active': newStatus,
        'updated_at': now.toIso8601String(),
      }).eq('id', id);

      if (db != null) {
        try {
          await db.markPabrikSynced(id);
        } catch (_) {}
      }
    } catch (e) {
      if (e is! PostgrestException && db != null) {
        return;
      }
      throw Exception(
        'Gagal mengubah status pabrik: ${AppExceptionHelper.toUserFriendlyMessage(e)}',
      );
    }
  }
}

final pabrikRepositoryProvider = Provider<PabrikRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  final db = ref.watch(appDatabaseProvider);
  return PabrikRepository(client, db);
});
