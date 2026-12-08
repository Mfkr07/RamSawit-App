import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:transaksi_sawit_app/core/database/app_database.dart';
import 'package:transaksi_sawit_app/core/sync/sync_engine.dart';
import 'package:transaksi_sawit_app/core/sync/sync_status_bar.dart';

class _FakeSyncRemoteAdapter implements SyncRemoteAdapter {
  @override
  bool get isReadyAndAuthenticated => true;

  final List<String> pushOrder = [];
  final Map<String, List<Map<String, dynamic>>> upsertedByTable = {};
  final Map<String, List<String>> deletedByTable = {};
  final Map<String, List<Map<String, dynamic>>> cloudTables;

  _FakeSyncRemoteAdapter({
    Map<String, List<Map<String, dynamic>>>? cloudTables,
  }) : cloudTables = cloudTables ?? {};

  @override
  Future<void> upsertRows(String table, List<Map<String, dynamic>> rows) async {
    pushOrder.add(table);
    upsertedByTable.putIfAbsent(table, () => []).addAll(rows);
  }

  @override
  Future<void> deleteById(String table, String id) async {
    pushOrder.add('delete:$table');
    deletedByTable.putIfAbsent(table, () => []).add(id);
  }

  @override
  Future<List<Map<String, dynamic>>> pullTable(
    String table, {
    String? updatedSinceIso,
    bool hasUpdatedAt = true,
  }) async {
    return cloudTables[table] ?? const [];
  }

  @override
  Future<List<Map<String, dynamic>>> pullItemsForTransaksiIds(
    List<String> transaksiIds,
  ) async {
    return const [];
  }
}

class _ThrowingPullAdapter extends _FakeSyncRemoteAdapter {
  @override
  Future<List<Map<String, dynamic>>> pullTable(
    String table, {
    String? updatedSinceIso,
    bool hasUpdatedAt = true,
  }) async {
    throw const PostgrestException(message: 'Bad Request', code: '400');
  }
}

void main() {
  late AppDatabase db;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('Tugas Bagian 28 & Opsi A: Bidirectional SyncEngine & SyncStatusBar Tests', () {
    test('SyncEngine initializes in idle/offline and counts unsynced records when offline', () async {
      final engine = SyncEngine(db);

      expect(engine.state.unsyncedCount, equals(0));

      await db.into(db.localTransaksi).insert(
            LocalTransaksiCompanion.insert(
              id: 'trx-sync-01',
              kodeTransaksi: 'TRX-SYNC-001',
              penjualId: 'penjual-uuid-1',
              tanggalTransaksi: DateTime.now(),
            ),
          );

      final count = await engine.refreshUnsyncedCount();
      expect(count, equals(1));
      expect(engine.state.unsyncedCount, equals(1));

      await engine.syncNow();
      expect(engine.state.status, equals(SyncStatus.offline));
      expect(engine.state.isOnline, isFalse);
      expect(engine.state.unsyncedCount, equals(1));

      engine.dispose();
    });

    test('Bidirectional Push & Pull: respects FK order, omits generated columns, handles tombstone deletes, and pulls cloud updates', () async {
      final now = DateTime(2026, 12, 8, 10, 0);

      // 1. Seed unsynced local records across modules
      await db.upsertLocalPenjual(
        LocalPenjualCompanion.insert(
          id: 'penjual-1',
          nama: 'Pak Hendra',
        ),
      );
      await db.upsertLocalPabrik(
        LocalPabrikCompanion.insert(
          id: 'pabrik-1',
          nama: 'PKS Sumber Sawit',
        ),
      );
      await db.upsertLocalTransaksi(
        LocalTransaksiCompanion.insert(
          id: 'trx-1',
          kodeTransaksi: 'TRX-20261208-0001',
          penjualId: 'penjual-1',
          tanggalTransaksi: now,
          alasanPembatalan: const Value('Koreksi nota'),
          status: const Value('dibatalkan'),
        ),
      );
      await db.replaceItemsForTransaksi('trx-1', [
        LocalTransaksiItemCompanion.insert(
          id: 'item-1',
          transaksiId: 'trx-1',
          jenisBuahId: 1,
          hargaPerKg: '2800',
          beratKotorKg: '1000.50',
          persentasePotongan: const Value('4'),
          beratBersihKg: '960.48',
          nilaiPotonganRp: const Value('112056'),
          subtotal: '2689344',
        ),
      ]);
      await db.upsertLocalPengirimanPabrik(
        LocalPengirimanPabrikCompanion.insert(
          id: 'krm-1',
          kodePengiriman: 'KRM-20261208-0001',
          pabrikId: 'pabrik-1',
          platNomor: 'BH 9999 AA',
          namaSopir: 'Rudi',
          tanggalKirim: now,
          beratDikirimKg: '8500.25',
          beratSampaiKg: const Value('8400.00'),
          beratDitolakKg: const Value('50.00'),
          persentasePotonganPabrik: const Value('3'),
          hargaJualPerKg: const Value('3150'),
          totalNilaiJual: const Value('25513425'),
          status: const Value('selesai'),
        ),
      );
      // Tombstone queued delete on pengeluaran
      await db.upsertLocalPengeluaran(
        LocalPengeluaranCompanion.insert(
          id: 'exp-del-1',
          tanggalPengeluaran: now,
          jenisPengeluaranId: 1,
          nominal: '100000',
          deletedAt: Value(now),
        ),
      );

      final fakeRemote = _FakeSyncRemoteAdapter(
        cloudTables: {
          'penjual': [
            {
              'id': 'penjual-cloud-2',
              'nama': 'Ibu Sari (Cloud)',
              'no_telepon': '08123456789',
              'is_active': true,
              'created_at': '2026-12-08T09:00:00Z',
              'updated_at': '2026-12-08T11:00:00Z',
            }
          ],
        },
      );

      final engine = SyncEngine(db, null, fakeRemote);
      engine.startPeriodicSync(interval: const Duration(seconds: 30));
      expect(engine.isPeriodicTimerActive, isTrue);

      await engine.syncNow();

      expect(engine.state.status, equals(SyncStatus.idle));
      expect(engine.state.isOnline, isTrue);
      expect(engine.state.unsyncedCount, equals(0));

      // Verify FK push order: master tables before transactional tables
      final penjualIdx = fakeRemote.pushOrder.indexOf('penjual');
      final trxIdx = fakeRemote.pushOrder.indexOf('transaksi');
      final itemIdx = fakeRemote.pushOrder.indexOf('transaksi_item');
      final pabrikIdx = fakeRemote.pushOrder.indexOf('pabrik');
      final krmIdx = fakeRemote.pushOrder.indexOf('pengiriman_pabrik');
      expect(penjualIdx, lessThan(trxIdx));
      expect(trxIdx, lessThan(itemIdx));
      expect(pabrikIdx, lessThan(krmIdx));

      // Verify Transaksi payload uses 'alasan_pembatalan'
      final pushedTrx = fakeRemote.upsertedByTable['transaksi']!.first;
      expect(pushedTrx['alasan_pembatalan'], equals('Koreksi nota'));
      expect(pushedTrx.containsKey('alasan_batal'), isFalse);

      // Verify TransaksiItem payload omits generated columns and uses String Decimal
      final pushedItem = fakeRemote.upsertedByTable['transaksi_item']!.first;
      expect(pushedItem['harga_per_kg'], isA<String>());
      expect(pushedItem['berat_kotor_kg'], equals('1000.50'));
      expect(pushedItem.containsKey('subtotal'), isFalse);
      expect(pushedItem.containsKey('berat_bersih_kg'), isFalse);
      expect(pushedItem.containsKey('nilai_potongan_rp'), isFalse);

      // Verify PengirimanPabrik payload omits all 6 generated columns
      final pushedKrm = fakeRemote.upsertedByTable['pengiriman_pabrik']!.first;
      expect(pushedKrm['berat_dikirim_kg'], equals('8500.25'));
      expect(pushedKrm.containsKey('total_nilai_jual'), isFalse);
      expect(pushedKrm.containsKey('berat_bersih_kg'), isFalse);
      expect(pushedKrm.containsKey('susut_buah_kg'), isFalse);

      // Verify tombstone hard-delete executed remotely and removed locally
      expect(fakeRemote.deletedByTable['pengeluaran'], contains('exp-del-1'));
      expect(await db.getLocalPengeluaranById('exp-del-1'), isNull);

      // Verify Pull phase saved cloud seller locally as synced
      final pulledSeller = await db.getLocalPenjualById('penjual-cloud-2');
      expect(pulledSeller, isNotNull);
      expect(pulledSeller!.nama, equals('Ibu Sari (Cloud)'));
      expect(pulledSeller.isSynced, isTrue);

      engine.dispose();
      expect(engine.isPeriodicTimerActive, isFalse);
    });

    testWidgets('SyncStatusBar renders correctly based on sync engine states', (tester) async {
      final engine = SyncEngine(db);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWithValue(db),
            syncEngineProvider.overrideWith((ref) => engine),
          ],
          child: const MaterialApp(
            home: Scaffold(
              body: SyncStatusBar(),
            ),
          ),
        ),
      );

      expect(find.text('Data tersinkron sempurna'), findsOneWidget);
      expect(find.text('Sinkron'), findsOneWidget);

      await db.into(db.localTransaksi).insert(
            LocalTransaksiCompanion.insert(
              id: 'trx-sync-02',
              kodeTransaksi: 'TRX-SYNC-002',
              penjualId: 'penjual-uuid-2',
              tanggalTransaksi: DateTime.now(),
            ),
          );
      await engine.refreshUnsyncedCount();
      await tester.pump();

      expect(
        find.text('1 transaksi tersimpan lokal (menunggu koneksi)'),
        findsOneWidget,
      );
    });

    test('chunkList splits large ID lists cleanly and syncNow translates PostgrestException', () async {
      final ids = List.generate(95, (i) => 'trx-uuid-$i');
      final chunks = SyncEngine.chunkList(ids, 40);
      expect(chunks.length, equals(3));
      expect(chunks[0].length, equals(40));
      expect(chunks[1].length, equals(40));
      expect(chunks[2].length, equals(15));
      expect(SyncEngine.chunkList(<String>[], 40), isEmpty);

      final engine = SyncEngine(db, null, _ThrowingPullAdapter());
      await engine.syncNow();
      expect(engine.state.status, equals(SyncStatus.error));
      expect(engine.state.errorMessage, equals('Kendala database: Bad Request'));
      engine.dispose();
    });
  });
}
