import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:transaksi_sawit_app/core/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('Drift SQLite v3 Offline-First Database Tests', () {
    test('Schema version is 3 and all 9 mirror tables exist', () {
      expect(db.schemaVersion, equals(3));
      expect(db.allTables.length, equals(9));
    });

    test('Insert and query offline LocalTransaksi & LocalTransaksiItem with aligned v3 columns', () async {
      final now = DateTime.now();

      await db.into(db.localTransaksi).insert(
            LocalTransaksiCompanion.insert(
              id: 'trx-offline-001',
              kodeTransaksi: 'TRX-20260930-MOB-0001',
              penjualId: 'penjual-uuid-123',
              tanggalTransaksi: now,
              jenisPembayaran: const Value('tunai'),
              alasanPembatalan: const Value(null),
              deviceId: const Value('MOB-KASIR-01'),
            ),
          );

      await db.into(db.localTransaksiItem).insert(
            LocalTransaksiItemCompanion.insert(
              id: 'item-offline-001',
              transaksiId: 'trx-offline-001',
              jenisBuahId: 1,
              hargaPerKg: '2500',
              beratKotorKg: '1200.50',
              persentasePotongan: const Value('4'),
              beratBersihKg: '1152.48',
              nilaiPotonganRp: const Value('120050'),
              subtotal: '2881200',
            ),
          );

      final unsynced = await db.getUnsyncedTransaksi();
      expect(unsynced.length, equals(1));
      expect(unsynced.first.kodeTransaksi, equals('TRX-20260930-MOB-0001'));
      expect(unsynced.first.isSynced, isFalse);
      expect(unsynced.first.deviceId, equals('MOB-KASIR-01'));

      final items = await db.getItemsByTransaksiId('trx-offline-001');
      expect(items.length, equals(1));
      expect(items.first.beratKotorKg, equals('1200.50'));
      expect(items.first.beratBersihKg, equals('1152.48'));
      expect(items.first.subtotal, equals('2881200'));

      final totalUnsynced = await db.getTotalUnsyncedCount();
      expect(totalUnsynced, equals(1));

      await db.markTransaksiSynced('trx-offline-001');
      expect(await db.getUnsyncedTransaksi(), isEmpty);
      expect(await db.getTotalUnsyncedCount(), equals(0));
    });

    test('Counts unsynced across master and operational tables and supports clearAllLocalData()', () async {
      final now = DateTime.now();

      await db.upsertLocalPenjual(
        LocalPenjualCompanion.insert(
          id: 'penjual-01',
          nama: 'Pak Budi',
        ),
      );
      await db.upsertLocalPabrik(
        LocalPabrikCompanion.insert(
          id: 'pabrik-01',
          nama: 'PKS Makmur',
          alamat: const Value('Jl. Lintas Timur'),
        ),
      );
      await db.upsertLocalPengirimanPabrik(
        LocalPengirimanPabrikCompanion.insert(
          id: 'krm-01',
          kodePengiriman: 'KRM-20261208-0001',
          pabrikId: 'pabrik-01',
          platNomor: 'BH 8123 XX',
          namaSopir: 'Agus',
          tanggalKirim: now,
          beratDikirimKg: '8500',
        ),
      );
      await db.upsertLocalPengeluaran(
        LocalPengeluaranCompanion.insert(
          id: 'out-01',
          tanggalPengeluaran: now,
          jenisPengeluaranId: 1,
          nominal: '150000',
          keterangan: const Value('Solar truk'),
        ),
      );
      await db.upsertLocalTopupSaldo(
        LocalTopupSaldoCompanion.insert(
          id: 'topup-01',
          tanggal: now,
          nominal: '25000000',
        ),
      );

      expect(await db.getTotalUnsyncedCount(), equals(5));

      await db.clearAllLocalData();
      expect(await db.getTotalUnsyncedCount(), equals(0));
      expect(await db.getAllLocalPenjual(), isEmpty);
      expect(await db.getAllLocalPabrik(), isEmpty);
      expect(await db.getAllLocalPengirimanPabrik(), isEmpty);
      expect(await db.getActiveLocalPengeluaran(), isEmpty);
      expect(await db.getActiveLocalTopupSaldo(), isEmpty);
    });
  });
}
