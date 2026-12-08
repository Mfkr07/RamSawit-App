import 'dart:math';
import 'package:decimal/decimal.dart';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/database/app_database.dart';
import '../../core/supabase_client.dart';
import '../../core/utils/app_exception_helper.dart';
import '../../models/paginated_result.dart';
import '../../models/pemakaian_saldo_harian.dart';
import '../../models/saldo_ringkasan.dart';
import '../../models/topup_saldo.dart';
import '../../models/transaksi.dart';
import '../../models/transaksi_non_tunai_harian.dart';
import '../transaksi/transaksi_repository.dart';

/// Item rincian transaksi pembelian yang mengurangi saldo untuk Laporan Saldo (FR-10.9)
class PembelianPengurangSaldo {
  final String id;
  final String kodeTransaksi;
  final DateTime tanggal;
  final String namaPenjual;
  final Decimal nominal;

  const PembelianPengurangSaldo({
    required this.id,
    required this.kodeTransaksi,
    required this.tanggal,
    required this.namaPenjual,
    required this.nominal,
  });

  factory PembelianPengurangSaldo.fromTransaksiRingkasan(TransaksiRingkasan tr) {
    return PembelianPengurangSaldo(
      id: tr.id,
      kodeTransaksi: tr.kodeTransaksi,
      tanggal: tr.tanggalTransaksi,
      namaPenjual: tr.namaPenjual,
      nominal: tr.totalNilai,
    );
  }
}

/// Repository untuk Modul Saldo / Dana Modal (PRD §7.10, Database.md §11)
/// Mendukung presisi Decimal dan offline-first Drift v3 (`LocalTopupSaldo`).
class SaldoRepository {
  final SupabaseClient? _client;
  final AppDatabase? _db;

  SaldoRepository([this._client, this._db]);

  bool get isDemoMode => !SupabaseConfig.isConfigured || _client == null;

  static final List<TopupSaldo> _demoTopupList = [];
  static final List<PembelianPengurangSaldo> _demoPembelianList = [];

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

  static void seedDemoDataForTesting() {
    _demoTopupList.clear();
    _demoPembelianList.clear();
    _demoTopupList.addAll([
      TopupSaldo(
        id: 'tp-today',
        tanggal: DateTime.now(),
        nominal: Decimal.parse('15000000'),
        keterangan: 'Top up kas modal operasional pagi ini',
        createdBy: 'demo-admin',
        createdByName: 'Administrator Sawit',
        createdAt: DateTime.now(),
      ),
      TopupSaldo(
        id: 'tp-1',
        tanggal: DateTime.now().subtract(const Duration(days: 15)),
        nominal: Decimal.parse('50000000'),
        keterangan: 'Modal awal operasional pembelian sawit',
        createdBy: 'demo-admin',
        createdByName: 'Administrator Sawit',
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
      ),
      TopupSaldo(
        id: 'tp-2',
        tanggal: DateTime.now().subtract(const Duration(days: 5)),
        nominal: Decimal.parse('25000000'),
        keterangan: 'Penambahan kas modal panen puncak',
        createdBy: 'demo-admin',
        createdByName: 'Administrator Sawit',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
    ]);
    _demoPembelianList.addAll([
      PembelianPengurangSaldo(
        id: 'trx-today-1',
        kodeTransaksi: 'TRX-20260920-001',
        tanggal: DateTime.now(),
        namaPenjual: 'Pak Budi Hartono',
        nominal: Decimal.parse('5200000'),
      ),
      PembelianPengurangSaldo(
        id: 'trx-today-2',
        kodeTransaksi: 'TRX-20260920-002',
        tanggal: DateTime.now(),
        namaPenjual: 'Haji Mansur',
        nominal: Decimal.parse('4800000'),
      ),
      PembelianPengurangSaldo(
        id: 'trx-past-1',
        kodeTransaksi: 'TRX-20260915-001',
        tanggal: DateTime.now().subtract(const Duration(days: 5)),
        namaPenjual: 'Siti Rahma',
        nominal: Decimal.parse('18500000'),
      ),
      PembelianPengurangSaldo(
        id: 'trx-past-2',
        kodeTransaksi: 'TRX-20260910-001',
        tanggal: DateTime.now().subtract(const Duration(days: 10)),
        namaPenjual: 'Wayan Sudirta',
        nominal: Decimal.parse('14000000'),
      ),
    ]);
  }

  static void clearDemoData() {
    _demoTopupList.clear();
    _demoPembelianList.clear();
  }

  TopupSaldo _fromLocalTopup(LocalTopupSaldoData row) {
    return TopupSaldo(
      id: row.id,
      tanggal: row.tanggal,
      nominal: Decimal.tryParse(row.nominal) ?? Decimal.zero,
      keterangan: row.keterangan,
      createdBy: row.createdBy,
      createdAt: row.createdAt,
    );
  }

  LocalTopupSaldoCompanion _toLocalCompanion(
    TopupSaldo t, {
    required bool isSynced,
  }) {
    return LocalTopupSaldoCompanion(
      id: Value(t.id),
      tanggal: Value(t.tanggal),
      nominal: Value(t.nominal.toString()),
      keterangan: Value(t.keterangan),
      createdBy: Value(t.createdBy),
      createdAt: Value(t.createdAt),
      deletedAt: const Value(null),
      isSynced: Value(isSynced),
      localUpdatedAt: Value(DateTime.now()),
    );
  }

  Future<void> _ensureDemoLoadedFromDrift() async {
    final db = _db;
    if (db == null) return;
    try {
      final localRows = await db.getActiveLocalTopupSaldo();
      final existingIds = _demoTopupList.map((t) => t.id).toSet();
      for (final row in localRows) {
        if (!existingIds.contains(row.id)) {
          _demoTopupList.add(_fromLocalTopup(row));
        }
      }
    } catch (_) {}
  }

  Future<List<PembelianPengurangSaldo>> _getLocalPembelianTunaiFromDrift() async {
    final db = _db;
    if (db == null) return const [];
    try {
      final trxRows = await db.getAllLocalTransaksi();
      final allItems = await db.getAllLocalTransaksiItems();
      final penjualRows = await db.getAllLocalPenjual(includeInactive: true);
      final penjualMap = {for (final p in penjualRows) p.id: p.nama};
      final itemsByTrx = <String, List<LocalTransaksiItemData>>{};
      for (final it in allItems) {
        itemsByTrx.putIfAbsent(it.transaksiId, () => []).add(it);
      }

      return trxRows
          .where((t) => t.status == 'selesai' && t.jenisPembayaran == 'tunai')
          .map((t) {
        final items = itemsByTrx[t.id] ?? const [];
        final total = items.fold<Decimal>(
          Decimal.zero,
          (sum, it) => sum + (Decimal.tryParse(it.subtotal) ?? Decimal.zero),
        );
        return PembelianPengurangSaldo(
          id: t.id,
          kodeTransaksi: t.kodeTransaksi,
          tanggal: t.tanggalTransaksi,
          namaPenjual: penjualMap[t.penjualId] ?? 'Petani Sawit',
          nominal: total,
        );
      }).toList();
    } catch (_) {
      return const [];
    }
  }

  List<PembelianPengurangSaldo> _getEffectiveDemoPembelian() {
    final map = <String, PembelianPengurangSaldo>{
      for (final p in _demoPembelianList) p.id: p,
    };
    for (final trx in TransaksiRepository.demoRingkasanList) {
      if (trx.status == 'selesai' && trx.jenisPembayaran == 'tunai') {
        map[trx.id] = PembelianPengurangSaldo.fromTransaksiRingkasan(trx);
      }
    }
    return map.values.toList();
  }

  bool _isWithinDates(DateTime dt, DateTime? startDate, DateTime? endDate) {
    final d = DateTime(dt.year, dt.month, dt.day);
    if (startDate != null) {
      final s = DateTime(startDate.year, startDate.month, startDate.day);
      if (d.isBefore(s)) return false;
    }
    if (endDate != null) {
      final e = DateTime(endDate.year, endDate.month, endDate.day);
      if (d.isAfter(e)) return false;
    }
    return true;
  }

  SaldoRingkasan _buildRingkasanFromLists({
    required List<TopupSaldo> topups,
    required List<PembelianPengurangSaldo> pembelians,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    final totalTopupAll = topups.fold<Decimal>(
      Decimal.zero,
      (sum, item) => sum + item.nominal,
    );
    final totalPemakaianAll = pembelians.fold<Decimal>(
      Decimal.zero,
      (sum, item) => sum + item.nominal,
    );

    Decimal totalTopupPeriode = totalTopupAll;
    Decimal totalPemakaianPeriode = totalPemakaianAll;

    if (startDate != null || endDate != null) {
      totalTopupPeriode = topups
          .where((t) => _isWithinDates(t.tanggal, startDate, endDate))
          .fold<Decimal>(Decimal.zero, (sum, item) => sum + item.nominal);
      totalPemakaianPeriode = pembelians
          .where((t) => _isWithinDates(t.tanggal, startDate, endDate))
          .fold<Decimal>(Decimal.zero, (sum, item) => sum + item.nominal);
    }

    return SaldoRingkasan(
      totalTopup: totalTopupAll,
      totalPemakaian: totalPemakaianAll,
      sisaSaldo: totalTopupAll - totalPemakaianAll,
      totalTopupPeriode: totalTopupPeriode,
      totalPemakaianPeriode: totalPemakaianPeriode,
    );
  }

  /// Mengambil data ringkasan saldo saat ini beserta total top up & pemakaian sesuai filter periode (FR-10.2, FR-10.3)
  Future<SaldoRingkasan> getSaldoRingkasan({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    if (isDemoMode) {
      await _ensureDemoLoadedFromDrift();
      await Future.delayed(const Duration(milliseconds: 100));
      return _buildRingkasanFromLists(
        topups: _demoTopupList,
        pembelians: _getEffectiveDemoPembelian(),
        startDate: startDate,
        endDate: endDate,
      );
    }

    try {
      final client = _client!;

      // 1. Ambil sisa saldo riil saat ini (seluruh waktu)
      SaldoRingkasan baseRingkasan;
      try {
        final viewRes = await client
            .from('v_saldo_ringkasan')
            .select()
            .maybeSingle();
        if (viewRes != null) {
          baseRingkasan = SaldoRingkasan.fromJson(viewRes);
        } else {
          baseRingkasan = SaldoRingkasan.zero();
        }
      } catch (_) {
        final topupList = await client.from('topup_saldo').select('nominal');
        final trxList = await client
            .from('v_transaksi_ringkasan')
            .select('total_nilai')
            .eq('status', 'selesai')
            .eq('jenis_pembayaran', 'tunai');

        var sumTopup = Decimal.zero;
        for (final item in (topupList as List)) {
          sumTopup +=
              Decimal.tryParse(item['nominal']?.toString() ?? '0') ?? Decimal.zero;
        }
        var sumTrx = Decimal.zero;
        for (final item in (trxList as List)) {
          sumTrx +=
              Decimal.tryParse(item['total_nilai']?.toString() ?? '0') ?? Decimal.zero;
        }

        baseRingkasan = SaldoRingkasan(
          totalTopup: sumTopup,
          totalPemakaian: sumTrx,
          sisaSaldo: sumTopup - sumTrx,
        );
      }

      // 2. Hitung total top up dan total pemakaian dalam periode filter secara paralel
      Decimal totalTopupPeriode = baseRingkasan.totalTopup;
      Decimal totalPemakaianPeriode = baseRingkasan.totalPemakaian;

      if (startDate != null || endDate != null) {
        var topupQuery = client.from('topup_saldo').select('nominal');
        var trxQuery = client
            .from('v_transaksi_ringkasan')
            .select('total_nilai')
            .eq('status', 'selesai')
            .eq('jenis_pembayaran', 'tunai');

        if (startDate != null) {
          final sStr = startDate.toIso8601String().split('T').first;
          topupQuery = topupQuery.gte('tanggal', sStr);
          trxQuery = trxQuery.gte('tanggal_transaksi', sStr);
        }
        if (endDate != null) {
          final eStr = endDate.toIso8601String().split('T').first;
          topupQuery = topupQuery.lte('tanggal', eStr);
          trxQuery = trxQuery.lte('tanggal_transaksi', eStr);
        }

        final periodeResults = await Future.wait<dynamic>([
          topupQuery,
          trxQuery,
        ]);

        final topupPeriodeRes = periodeResults[0] as List;
        totalTopupPeriode = Decimal.zero;
        for (final item in topupPeriodeRes) {
          totalTopupPeriode +=
              Decimal.tryParse(item['nominal']?.toString() ?? '0') ?? Decimal.zero;
        }

        final trxPeriodeRes = periodeResults[1] as List;
        totalPemakaianPeriode = Decimal.zero;
        for (final item in trxPeriodeRes) {
          totalPemakaianPeriode +=
              Decimal.tryParse(item['total_nilai']?.toString() ?? '0') ?? Decimal.zero;
        }
      }

      return baseRingkasan.copyWith(
        totalTopupPeriode: totalTopupPeriode,
        totalPemakaianPeriode: totalPemakaianPeriode,
      );
    } catch (e) {
      final db = _db;
      if (db != null && e is! AuthException) {
        try {
          final topups =
              (await db.getActiveLocalTopupSaldo()).map(_fromLocalTopup).toList();
          final pembelians = await _getLocalPembelianTunaiFromDrift();
          return _buildRingkasanFromLists(
            topups: topups,
            pembelians: pembelians,
            startDate: startDate,
            endDate: endDate,
          );
        } catch (_) {}
      }
      throw Exception(AppExceptionHelper.toUserFriendlyMessage(e));
    }
  }

  PaginatedResult<TopupSaldo> _filterAndPaginateTopup(
    List<TopupSaldo> source, {
    DateTime? startDate,
    DateTime? endDate,
    int page = 1,
    int pageSize = 15,
  }) {
    var filtered = source
        .where((t) => _isWithinDates(t.tanggal, startDate, endDate))
        .toList()
      ..sort((a, b) => b.tanggal.compareTo(a.tanggal));

    final totalCount = filtered.length;
    final from = (page - 1) * pageSize;
    final to = (from + pageSize).clamp(0, totalCount);
    final items = from < totalCount ? filtered.sublist(from, to) : <TopupSaldo>[];

    return PaginatedResult<TopupSaldo>(
      items: items,
      totalCount: totalCount,
      page: page,
      pageSize: pageSize,
    );
  }

  /// Mengambil daftar riwayat top up dengan paginasi dan filter tanggal (FR-10.4)
  Future<PaginatedResult<TopupSaldo>> fetchTopupPaginated({
    DateTime? startDate,
    DateTime? endDate,
    int page = 1,
    int pageSize = 15,
  }) async {
    if (isDemoMode) {
      await _ensureDemoLoadedFromDrift();
      await Future.delayed(const Duration(milliseconds: 120));
      return _filterAndPaginateTopup(
        _demoTopupList,
        startDate: startDate,
        endDate: endDate,
        page: page,
        pageSize: pageSize,
      );
    }

    try {
      var countQuery = _client!.from('topup_saldo').select('id');
      if (startDate != null) {
        countQuery = countQuery.gte(
          'tanggal',
          startDate.toIso8601String().split('T').first,
        );
      }
      if (endDate != null) {
        countQuery = countQuery.lte(
          'tanggal',
          endDate.toIso8601String().split('T').first,
        );
      }

      final countResponse = await countQuery;
      final totalCount = (countResponse as List).length;

      var query = _client.from('topup_saldo').select('*');

      if (startDate != null) {
        query = query.gte(
          'tanggal',
          startDate.toIso8601String().split('T').first,
        );
      }
      if (endDate != null) {
        query = query.lte(
          'tanggal',
          endDate.toIso8601String().split('T').first,
        );
      }

      final from = (page - 1) * pageSize;
      final to = from + pageSize - 1;

      final response = await query
          .order('tanggal', ascending: false)
          .order('created_at', ascending: false)
          .range(from, to);

      final items = (response as List<dynamic>)
          .map((json) => TopupSaldo.fromJson(json as Map<String, dynamic>))
          .toList();

      final db = _db;
      if (db != null) {
        try {
          for (final t in items) {
            final existing = await db.getLocalTopupSaldoById(t.id);
            if (existing == null || existing.isSynced) {
              await db.upsertLocalTopupSaldo(_toLocalCompanion(t, isSynced: true));
            }
          }
        } catch (_) {}
      }

      return PaginatedResult<TopupSaldo>(
        items: items,
        totalCount: totalCount,
        page: page,
        pageSize: pageSize,
      );
    } catch (e) {
      final db = _db;
      if (db != null && e is! AuthException) {
        try {
          final topups =
              (await db.getActiveLocalTopupSaldo()).map(_fromLocalTopup).toList();
          return _filterAndPaginateTopup(
            topups,
            startDate: startDate,
            endDate: endDate,
            page: page,
            pageSize: pageSize,
          );
        } catch (_) {}
      }
      throw Exception(AppExceptionHelper.toUserFriendlyMessage(e));
    }
  }

  /// Mengambil semua entri top up dalam periode (untuk Export Laporan Saldo Bagian 2)
  Future<List<TopupSaldo>> fetchAllTopupForPeriod({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final paginated = await fetchTopupPaginated(
      startDate: startDate,
      endDate: endDate,
      page: 1,
      pageSize: 10000,
    );
    return paginated.items;
  }

  /// Mengambil rincian transaksi pembelian berstatus 'selesai' & 'tunai' dalam rentang tanggal
  /// untuk Export Laporan Saldo Bagian 3 (FR-10.9)
  Future<List<PembelianPengurangSaldo>> fetchTransaksiPembelianRingkasForPeriod({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 120));
      final list = _getEffectiveDemoPembelian()
          .where((p) => _isWithinDates(p.tanggal, startDate, endDate))
          .toList()
        ..sort((a, b) => b.tanggal.compareTo(a.tanggal));
      return list;
    }

    try {
      var query = _client!
          .from('v_transaksi_ringkasan')
          .select(
              'id, kode_transaksi, tanggal_transaksi, status, nama_penjual, total_nilai, jenis_pembayaran')
          .eq('status', 'selesai')
          .eq('jenis_pembayaran', 'tunai');

      if (startDate != null) {
        query = query.gte(
          'tanggal_transaksi',
          startDate.toIso8601String().split('T').first,
        );
      }
      if (endDate != null) {
        query = query.lte(
          'tanggal_transaksi',
          endDate.toIso8601String().split('T').first,
        );
      }

      final response = await query
          .order('tanggal_transaksi', ascending: false)
          .limit(10000);

      return (response as List<dynamic>).map((json) {
        final rawNilai = json['total_nilai'] ?? '0';
        return PembelianPengurangSaldo(
          id: json['id'] as String,
          kodeTransaksi: json['kode_transaksi'] as String? ?? '-',
          tanggal: json['tanggal_transaksi'] != null
              ? DateTime.parse(json['tanggal_transaksi'] as String)
              : DateTime.now(),
          namaPenjual: json['nama_penjual'] as String? ?? 'Penjual',
          nominal: Decimal.parse(rawNilai.toString()),
        );
      }).toList();
    } catch (e) {
      if (_db != null && e is! AuthException) {
        try {
          final local = await _getLocalPembelianTunaiFromDrift();
          return local
              .where((p) => _isWithinDates(p.tanggal, startDate, endDate))
              .toList()
            ..sort((a, b) => b.tanggal.compareTo(a.tanggal));
        } catch (_) {}
      }
      throw Exception(AppExceptionHelper.toUserFriendlyMessage(e));
    }
  }

  /// Mencatat Top Up dana modal baru (Local-first write-through)
  Future<TopupSaldo> createTopup({
    required DateTime tanggal,
    required Decimal nominal,
    String? keterangan,
  }) async {
    if (nominal <= Decimal.zero) {
      throw const FormatException(
          'Nominal top up harus lebih besar dari Rp 0.');
    }

    final userId = _client?.auth.currentUser?.id;
    final userName =
        _client?.auth.currentUser?.userMetadata?['nama'] as String? ??
            'Administrator';
    final cleanKet =
        keterangan?.trim().isEmpty == true ? null : keterangan?.trim();
    final now = DateTime.now();

    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 120));
      final newId = 'tp-${now.millisecondsSinceEpoch}';
      final created = TopupSaldo(
        id: newId,
        tanggal: tanggal,
        nominal: nominal,
        keterangan: cleanKet,
        createdBy: userId ?? 'demo-admin',
        createdByName: userName,
        createdAt: now,
      );
      _demoTopupList.insert(0, created);

      final db = _db;
      if (db != null) {
        try {
          await db.upsertLocalTopupSaldo(
            _toLocalCompanion(created, isSynced: false),
          );
        } catch (_) {}
      }

      return created;
    }

    final draftId = _generateUuidV4();
    final localDraft = TopupSaldo(
      id: draftId,
      tanggal: tanggal,
      nominal: nominal,
      keterangan: cleanKet,
      createdBy: userId,
      createdByName: userName,
      createdAt: now,
    );

    final db = _db;
    if (db != null) {
      try {
        await db.upsertLocalTopupSaldo(
          _toLocalCompanion(localDraft, isSynced: false),
        );
      } catch (_) {}
    }

    try {
      final insertData = {
        'id': draftId,
        'tanggal': tanggal.toIso8601String().split('T').first,
        'nominal': nominal.toString(),
        'keterangan': ?cleanKet,
        'created_by': ?userId,
      };

      final response = await _client!
          .from('topup_saldo')
          .insert(insertData)
          .select('*')
          .single();

      final saved = TopupSaldo.fromJson(response);
      if (db != null) {
        try {
          await db.upsertLocalTopupSaldo(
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
          await db.hardDeleteLocalTopupSaldo(draftId);
        } catch (_) {}
      }
      throw Exception(AppExceptionHelper.toUserFriendlyMessage(e));
    }
  }

  /// Menghapus catatan top up (dengan tombstone offline sync)
  Future<void> deleteTopup(String id) async {
    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 100));
      _demoTopupList.removeWhere((t) => t.id == id);
      final db = _db;
      if (db != null) {
        try {
          await db.hardDeleteLocalTopupSaldo(id);
        } catch (_) {}
      }
      return;
    }

    final db = _db;
    if (db != null) {
      try {
        await db.softDeleteLocalTopupSaldo(id);
      } catch (_) {}
    }

    try {
      await _client!.from('topup_saldo').delete().eq('id', id);
      if (db != null) {
        try {
          await db.hardDeleteLocalTopupSaldo(id);
        } catch (_) {}
      }
    } catch (e) {
      if (e is! PostgrestException && db != null) {
        return;
      }
      throw Exception(AppExceptionHelper.toUserFriendlyMessage(e));
    }
  }

  List<PemakaianSaldoHarian> _groupPemakaianByDay(
    List<PembelianPengurangSaldo> filtered,
  ) {
    final Map<String, (DateTime, Decimal, int)> groups = {};
    for (final item in filtered) {
      final dateKey =
          '${item.tanggal.year}-${item.tanggal.month.toString().padLeft(2, '0')}-${item.tanggal.day.toString().padLeft(2, '0')}';
      final prev = groups[dateKey];
      if (prev != null) {
        groups[dateKey] = (prev.$1, prev.$2 + item.nominal, prev.$3 + 1);
      } else {
        groups[dateKey] = (
          DateTime(item.tanggal.year, item.tanggal.month, item.tanggal.day),
          item.nominal,
          1,
        );
      }
    }

    final result = groups.values
        .map((g) => PemakaianSaldoHarian(
              tanggal: g.$1,
              totalPemakaian: g.$2,
              jumlahTransaksi: g.$3,
            ))
        .toList();
    result.sort((a, b) => b.tanggal.compareTo(a.tanggal));
    return result;
  }

  /// Mengambil data total pemakaian saldo oleh kasir per hari (minus -)
  Future<List<PemakaianSaldoHarian>> fetchPemakaianHarian({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    if (isDemoMode) {
      await Future.delayed(const Duration(milliseconds: 100));
      final filtered = _getEffectiveDemoPembelian()
          .where((t) => _isWithinDates(t.tanggal, startDate, endDate))
          .toList();
      return _groupPemakaianByDay(filtered);
    }

    try {
      final client = _client!;
      var query = client
          .from('v_transaksi_ringkasan')
          .select('tanggal_transaksi, total_nilai')
          .eq('status', 'selesai')
          .eq('jenis_pembayaran', 'tunai');

      if (startDate != null) {
        query = query.gte(
          'tanggal_transaksi',
          startDate.toIso8601String().split('T').first,
        );
      }
      if (endDate != null) {
        query = query.lte(
          'tanggal_transaksi',
          endDate.toIso8601String().split('T').first,
        );
      }

      final response =
          await query.order('tanggal_transaksi', ascending: false).limit(5000);
      final Map<String, (DateTime, Decimal, int)> groups = {};

      for (final row in (response as List)) {
        final rawDate = row['tanggal_transaksi']?.toString();
        if (rawDate == null) continue;
        final dateKey = rawDate.split('T').first;
        final dt = DateTime.tryParse(dateKey) ?? DateTime.now();
        final val =
            Decimal.tryParse(row['total_nilai']?.toString() ?? '0') ?? Decimal.zero;

        final prev = groups[dateKey];
        if (prev != null) {
          groups[dateKey] = (prev.$1, prev.$2 + val, prev.$3 + 1);
        } else {
          groups[dateKey] = (dt, val, 1);
        }
      }

      final result = groups.values
          .map((g) => PemakaianSaldoHarian(
                tanggal: g.$1,
                totalPemakaian: g.$2,
                jumlahTransaksi: g.$3,
              ))
          .toList();
      result.sort((a, b) => b.tanggal.compareTo(a.tanggal));
      return result;
    } catch (e) {
      if (_db != null && e is! AuthException) {
        try {
          final local = await _getLocalPembelianTunaiFromDrift();
          return _groupPemakaianByDay(
            local
                .where((t) => _isWithinDates(t.tanggal, startDate, endDate))
                .toList(),
          );
        } catch (_) {}
      }
      throw Exception(AppExceptionHelper.toUserFriendlyMessage(e));
    }
  }

  /// Mengambil daftar agregasi transaksi non tunai per hari dari view `v_transaksi_non_tunai_harian` (PRD §7.10 FR-10.10)
  Future<List<TransaksiNonTunaiHarian>> fetchTransaksiNonTunaiHarian({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    if (isDemoMode) {
      final Map<String, (DateTime, Decimal, int)> groups = {};
      for (final trx in TransaksiRepository.demoRingkasanList) {
        if (trx.status != 'selesai' || trx.jenisPembayaran != 'non_tunai') {
          continue;
        }
        if (!_isWithinDates(trx.tanggalTransaksi, startDate, endDate)) continue;
        final dateKey =
            '${trx.tanggalTransaksi.year}-${trx.tanggalTransaksi.month.toString().padLeft(2, '0')}-${trx.tanggalTransaksi.day.toString().padLeft(2, '0')}';
        final prev = groups[dateKey];
        if (prev != null) {
          groups[dateKey] = (prev.$1, prev.$2 + trx.totalNilai, prev.$3 + 1);
        } else {
          groups[dateKey] = (
            DateTime(trx.tanggalTransaksi.year, trx.tanggalTransaksi.month,
                trx.tanggalTransaksi.day),
            trx.totalNilai,
            1,
          );
        }
      }
      final result = groups.values
          .map((g) => TransaksiNonTunaiHarian(
                tanggal: g.$1,
                totalNilai: g.$2,
                jumlahTransaksi: g.$3,
              ))
          .toList()
        ..sort((a, b) => b.tanggal.compareTo(a.tanggal));
      return result;
    }

    try {
      var query = _client!.from('v_transaksi_non_tunai_harian').select();

      if (startDate != null) {
        query = query.gte(
          'tanggal',
          startDate.toIso8601String().split('T').first,
        );
      }
      if (endDate != null) {
        query = query.lte(
          'tanggal',
          endDate.toIso8601String().split('T').first,
        );
      }

      final response = await query.order('tanggal', ascending: false);
      return (response as List<dynamic>)
          .map((json) =>
              TransaksiNonTunaiHarian.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Membangun linimasa aktivitas mutasi saldo dari data yang sudah diambil
  List<MutasiSaldoItem> buildMutasiLinimasa({
    required List<TopupSaldo> topups,
    required List<PemakaianSaldoHarian> pemakaians,
  }) {
    final List<MutasiSaldoItem> list = [
      ...topups.map((t) => MutasiSaldoItem.topup(t)),
      ...pemakaians.map((p) => MutasiSaldoItem.pemakaian(p)),
    ];

    list.sort((a, b) => b.tanggal.compareTo(a.tanggal));
    return list;
  }

  /// Mengambil linimasa aktivitas mutasi saldo (+ Top Up per aksi, - Pemakaian per hari)
  Future<List<MutasiSaldoItem>> fetchMutasiLinimasa({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final results = await Future.wait<dynamic>([
      fetchAllTopupForPeriod(startDate: startDate, endDate: endDate),
      fetchPemakaianHarian(startDate: startDate, endDate: endDate),
    ]);
    return buildMutasiLinimasa(
      topups: results[0] as List<TopupSaldo>,
      pemakaians: results[1] as List<PemakaianSaldoHarian>,
    );
  }
}

final saldoRepositoryProvider = Provider<SaldoRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  final db = ref.watch(appDatabaseProvider);
  return SaldoRepository(client, db);
});
