import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  LocalPenjual,
  LocalJenisBuah,
  LocalTransaksi,
  LocalTransaksiItem,
  LocalPabrik,
  LocalPengirimanPabrik,
  LocalJenisPengeluaran,
  LocalPengeluaran,
  LocalTopupSaldo,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        onUpgrade: (m, from, to) async {
          if (from < 3) {
            for (final table in allTables) {
              await m.deleteTable(table.actualTableName);
            }
            await m.createAll();
          }
        },
      );

  static QueryExecutor _openConnection() {
    if (!kIsWeb && Platform.environment.containsKey('FLUTTER_TEST')) {
      return NativeDatabase.memory();
    }

    return driftDatabase(
      name: 'sawit_offline_db',
      native: const DriftNativeOptions(
        shareAcrossIsolates: true,
      ),
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
        onResult: (result) {
          if (result.missingFeatures.isNotEmpty) {
            // ignore: avoid_print
            print(
              'Drift Web warning: missing features: ${result.missingFeatures}',
            );
          }
        },
      ),
    );
  }

  // ===========================================================================
  // MASTER: PENJUAL
  // ===========================================================================

  Future<List<LocalPenjualData>> getAllLocalPenjual({
    bool includeInactive = true,
  }) {
    final q = select(localPenjual)
      ..where((t) => t.deletedAt.isNull())
      ..orderBy([(t) => OrderingTerm.asc(t.nama)]);
    if (!includeInactive) {
      q.where((t) => t.isActive.equals(true));
    }
    return q.get();
  }

  Future<LocalPenjualData?> getLocalPenjualById(String id) {
    return (select(localPenjual)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<LocalPenjualData>> getUnsyncedPenjual() {
    return (select(localPenjual)..where((t) => t.isSynced.equals(false))).get();
  }

  Future<void> upsertLocalPenjual(LocalPenjualCompanion entry) {
    return into(localPenjual).insertOnConflictUpdate(entry);
  }

  Future<int> markPenjualSynced(String id) {
    return (update(localPenjual)..where((t) => t.id.equals(id))).write(
      const LocalPenjualCompanion(isSynced: Value(true)),
    );
  }

  // ===========================================================================
  // MASTER: JENIS BUAH
  // ===========================================================================

  Future<List<LocalJenisBuahData>> getAllLocalJenisBuah({
    bool activeOnly = false,
  }) {
    final q = select(localJenisBuah)
      ..where((t) => t.deletedAt.isNull())
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
    if (activeOnly) {
      q.where((t) => t.isActive.equals(true));
    }
    return q.get();
  }

  Future<List<LocalJenisBuahData>> getUnsyncedJenisBuah() {
    return (select(localJenisBuah)..where((t) => t.isSynced.equals(false)))
        .get();
  }

  Future<void> upsertLocalJenisBuah(LocalJenisBuahCompanion entry) {
    return into(localJenisBuah).insertOnConflictUpdate(entry);
  }

  Future<int> markJenisBuahSynced(int id) {
    return (update(localJenisBuah)..where((t) => t.id.equals(id))).write(
      const LocalJenisBuahCompanion(isSynced: Value(true)),
    );
  }

  // ===========================================================================
  // MASTER: PABRIK
  // ===========================================================================

  Future<List<LocalPabrikData>> getAllLocalPabrik({
    bool includeInactive = true,
  }) {
    final q = select(localPabrik)
      ..where((t) => t.deletedAt.isNull())
      ..orderBy([(t) => OrderingTerm.asc(t.nama)]);
    if (!includeInactive) {
      q.where((t) => t.isActive.equals(true));
    }
    return q.get();
  }

  Future<LocalPabrikData?> getLocalPabrikById(String id) {
    return (select(localPabrik)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<LocalPabrikData>> getUnsyncedPabrik() {
    return (select(localPabrik)..where((t) => t.isSynced.equals(false))).get();
  }

  Future<void> upsertLocalPabrik(LocalPabrikCompanion entry) {
    return into(localPabrik).insertOnConflictUpdate(entry);
  }

  Future<int> markPabrikSynced(String id) {
    return (update(localPabrik)..where((t) => t.id.equals(id))).write(
      const LocalPabrikCompanion(isSynced: Value(true)),
    );
  }

  // ===========================================================================
  // MASTER: JENIS PENGELUARAN
  // ===========================================================================

  Future<List<LocalJenisPengeluaranData>> getAllLocalJenisPengeluaran({
    bool activeOnly = false,
  }) {
    final q = select(localJenisPengeluaran)
      ..where((t) => t.deletedAt.isNull())
      ..orderBy([(t) => OrderingTerm.asc(t.id)]);
    if (activeOnly) {
      q.where((t) => t.isActive.equals(true));
    }
    return q.get();
  }

  Future<List<LocalJenisPengeluaranData>> getUnsyncedJenisPengeluaran() {
    return (select(localJenisPengeluaran)
          ..where((t) => t.isSynced.equals(false)))
        .get();
  }

  Future<void> upsertLocalJenisPengeluaran(
    LocalJenisPengeluaranCompanion entry,
  ) {
    return into(localJenisPengeluaran).insertOnConflictUpdate(entry);
  }

  Future<int> markJenisPengeluaranSynced(int id) {
    return (update(localJenisPengeluaran)..where((t) => t.id.equals(id))).write(
      const LocalJenisPengeluaranCompanion(isSynced: Value(true)),
    );
  }

  // ===========================================================================
  // TRANSAKSI & ITEM PEMBELIAN TBS
  // ===========================================================================

  Future<List<LocalTransaksiData>> getAllLocalTransaksi() {
    return (select(localTransaksi)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([
            (t) => OrderingTerm.desc(t.tanggalTransaksi),
            (t) => OrderingTerm.desc(t.createdAt),
          ]))
        .get();
  }

  Future<LocalTransaksiData?> getLocalTransaksiById(String id) {
    return (select(localTransaksi)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<LocalTransaksiData>> getUnsyncedTransaksi() {
    return (select(localTransaksi)..where((t) => t.isSynced.equals(false)))
        .get();
  }

  Future<void> upsertLocalTransaksi(LocalTransaksiCompanion entry) {
    return into(localTransaksi).insertOnConflictUpdate(entry);
  }

  Future<int> markTransaksiSynced(String id) async {
    await (update(localTransaksiItem)..where((t) => t.transaksiId.equals(id)))
        .write(const LocalTransaksiItemCompanion(isSynced: Value(true)));
    return (update(localTransaksi)..where((t) => t.id.equals(id))).write(
      const LocalTransaksiCompanion(isSynced: Value(true)),
    );
  }

  Future<List<LocalTransaksiItemData>> getItemsByTransaksiId(
    String transaksiId,
  ) {
    return (select(localTransaksiItem)
          ..where((t) => t.transaksiId.equals(transaksiId)))
        .get();
  }

  Future<List<LocalTransaksiItemData>> getAllLocalTransaksiItems() {
    return select(localTransaksiItem).get();
  }

  Future<void> replaceItemsForTransaksi(
    String transaksiId,
    List<LocalTransaksiItemCompanion> items,
  ) {
    return transaction(() async {
      await (delete(localTransaksiItem)
            ..where((t) => t.transaksiId.equals(transaksiId)))
          .go();
      for (final item in items) {
        await into(localTransaksiItem).insertOnConflictUpdate(item);
      }
    });
  }

  // ===========================================================================
  // PENGIRIMAN PABRIK (2 FASE)
  // ===========================================================================

  Future<List<LocalPengirimanPabrikData>> getAllLocalPengirimanPabrik() {
    return (select(localPengirimanPabrik)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([
            (t) => OrderingTerm.desc(t.tanggalKirim),
            (t) => OrderingTerm.desc(t.createdAt),
          ]))
        .get();
  }

  Future<LocalPengirimanPabrikData?> getLocalPengirimanById(String id) {
    return (select(localPengirimanPabrik)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<LocalPengirimanPabrikData>> getUnsyncedPengirimanPabrik() {
    return (select(localPengirimanPabrik)
          ..where((t) => t.isSynced.equals(false)))
        .get();
  }

  Future<void> upsertLocalPengirimanPabrik(
    LocalPengirimanPabrikCompanion entry,
  ) {
    return into(localPengirimanPabrik).insertOnConflictUpdate(entry);
  }

  Future<int> markPengirimanPabrikSynced(String id) {
    return (update(localPengirimanPabrik)..where((t) => t.id.equals(id))).write(
      const LocalPengirimanPabrikCompanion(isSynced: Value(true)),
    );
  }

  // ===========================================================================
  // PENGELUARAN OPERASIONAL (Supports Tombstone Hard-Delete Sync)
  // ===========================================================================

  Future<List<LocalPengeluaranData>> getActiveLocalPengeluaran() {
    return (select(localPengeluaran)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([
            (t) => OrderingTerm.desc(t.tanggalPengeluaran),
            (t) => OrderingTerm.desc(t.createdAt),
          ]))
        .get();
  }

  Future<LocalPengeluaranData?> getLocalPengeluaranById(String id) {
    return (select(localPengeluaran)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<LocalPengeluaranData>> getUnsyncedPengeluaran() {
    return (select(localPengeluaran)..where((t) => t.isSynced.equals(false)))
        .get();
  }

  Future<void> upsertLocalPengeluaran(LocalPengeluaranCompanion entry) {
    return into(localPengeluaran).insertOnConflictUpdate(entry);
  }

  Future<int> softDeleteLocalPengeluaran(String id) {
    final now = DateTime.now();
    return (update(localPengeluaran)..where((t) => t.id.equals(id))).write(
      LocalPengeluaranCompanion(
        deletedAt: Value(now),
        localUpdatedAt: Value(now),
        isSynced: const Value(false),
      ),
    );
  }

  Future<int> hardDeleteLocalPengeluaran(String id) {
    return (delete(localPengeluaran)..where((t) => t.id.equals(id))).go();
  }

  Future<int> markPengeluaranSynced(String id) {
    return (update(localPengeluaran)..where((t) => t.id.equals(id))).write(
      const LocalPengeluaranCompanion(isSynced: Value(true)),
    );
  }

  // ===========================================================================
  // TOPUP SALDO MODAL (Supports Tombstone Hard-Delete Sync)
  // ===========================================================================

  Future<List<LocalTopupSaldoData>> getActiveLocalTopupSaldo() {
    return (select(localTopupSaldo)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([
            (t) => OrderingTerm.desc(t.tanggal),
            (t) => OrderingTerm.desc(t.createdAt),
          ]))
        .get();
  }

  Future<LocalTopupSaldoData?> getLocalTopupSaldoById(String id) {
    return (select(localTopupSaldo)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<LocalTopupSaldoData>> getUnsyncedTopupSaldo() {
    return (select(localTopupSaldo)..where((t) => t.isSynced.equals(false)))
        .get();
  }

  Future<void> upsertLocalTopupSaldo(LocalTopupSaldoCompanion entry) {
    return into(localTopupSaldo).insertOnConflictUpdate(entry);
  }

  Future<int> softDeleteLocalTopupSaldo(String id) {
    final now = DateTime.now();
    return (update(localTopupSaldo)..where((t) => t.id.equals(id))).write(
      LocalTopupSaldoCompanion(
        deletedAt: Value(now),
        localUpdatedAt: Value(now),
        isSynced: const Value(false),
      ),
    );
  }

  Future<int> hardDeleteLocalTopupSaldo(String id) {
    return (delete(localTopupSaldo)..where((t) => t.id.equals(id))).go();
  }

  Future<int> markTopupSaldoSynced(String id) {
    return (update(localTopupSaldo)..where((t) => t.id.equals(id))).write(
      const LocalTopupSaldoCompanion(isSynced: Value(true)),
    );
  }

  // ===========================================================================
  // GLOBAL SYNC METRICS & TENANT ISOLATION
  // ===========================================================================

  /// Counts all unsynced root records across all master & operational modules.
  /// (`localTransaksiItem` is synced atomically with its parent `localTransaksi`).
  Future<int> getTotalUnsyncedCount() async {
    final results = await Future.wait<int>([
      (select(localJenisBuah)..where((t) => t.isSynced.equals(false)))
          .get()
          .then((l) => l.length),
      (select(localJenisPengeluaran)..where((t) => t.isSynced.equals(false)))
          .get()
          .then((l) => l.length),
      (select(localPenjual)..where((t) => t.isSynced.equals(false)))
          .get()
          .then((l) => l.length),
      (select(localPabrik)..where((t) => t.isSynced.equals(false)))
          .get()
          .then((l) => l.length),
      (select(localTransaksi)..where((t) => t.isSynced.equals(false)))
          .get()
          .then((l) => l.length),
      (select(localPengirimanPabrik)..where((t) => t.isSynced.equals(false)))
          .get()
          .then((l) => l.length),
      (select(localPengeluaran)..where((t) => t.isSynced.equals(false)))
          .get()
          .then((l) => l.length),
      (select(localTopupSaldo)..where((t) => t.isSynced.equals(false)))
          .get()
          .then((l) => l.length),
    ]);
    return results.fold<int>(0, (sum, c) => sum + c);
  }

  /// Wipes all cached/local rows when switching tenants to prevent cross-tenant leakage.
  Future<void> clearAllLocalData() {
    return transaction(() async {
      await delete(localTransaksiItem).go();
      await delete(localTransaksi).go();
      await delete(localPengirimanPabrik).go();
      await delete(localPengeluaran).go();
      await delete(localTopupSaldo).go();
      await delete(localPenjual).go();
      await delete(localPabrik).go();
      await delete(localJenisBuah).go();
      await delete(localJenisPengeluaran).go();
    });
  }
}

/// Riverpod provider for singleton AppDatabase instance.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});
