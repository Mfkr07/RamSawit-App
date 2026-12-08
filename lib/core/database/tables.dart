import 'package:drift/drift.dart';

/// Synchronization metadata mixin for all offline-first tables.
mixin SyncColumns on Table {
  /// Whether this record has been synchronized with Supabase cloud.
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();

  /// Optional originating device identifier (e.g. 'MOB-xxx' or 'DSK-xxx').
  TextColumn get deviceId => text().nullable()();

  /// Timestamp of the latest local modification.
  DateTimeColumn get localUpdatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  /// Tombstone timestamp for queued hard-deletes to propagate to cloud.
  DateTimeColumn get deletedAt => dateTime().nullable()();
}

/// Local mirror of `public.penjual`
class LocalPenjual extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get nama => text()();
  TextColumn get noTelepon => text().nullable()();
  TextColumn get alamat => text().nullable()();
  TextColumn get catatan => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local mirror of `public.jenis_buah`
class LocalJenisBuah extends Table with SyncColumns {
  IntColumn get id => integer()();
  TextColumn get kode => text()();
  TextColumn get nama => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local mirror of `public.pabrik`
class LocalPabrik extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get nama => text()();
  TextColumn get alamat => text().nullable()();
  TextColumn get kontak => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local mirror of `public.jenis_pengeluaran`
class LocalJenisPengeluaran extends Table with SyncColumns {
  IntColumn get id => integer()();
  TextColumn get nama => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local mirror of `public.transaksi`
class LocalTransaksi extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get kodeTransaksi => text().unique()();
  TextColumn get penjualId => text()();
  DateTimeColumn get tanggalTransaksi => dateTime()();
  TextColumn get status =>
      text().withDefault(const Constant('selesai'))(); // 'draft' | 'selesai' | 'dibatalkan'
  TextColumn get jenisPembayaran =>
      text().withDefault(const Constant('tunai'))(); // 'tunai' | 'non_tunai'
  TextColumn get catatan => text().nullable()();
  TextColumn get alasanPembatalan => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local mirror of `public.transaksi_item` (Decimal values stored as exact Strings)
class LocalTransaksiItem extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get transaksiId => text()();
  IntColumn get jenisBuahId => integer()();
  TextColumn get hargaPerKg => text()();
  TextColumn get beratKotorKg => text()();
  TextColumn get persentasePotongan =>
      text().withDefault(const Constant('0'))();
  TextColumn get beratBersihKg => text()();
  TextColumn get nilaiPotonganRp =>
      text().withDefault(const Constant('0'))();
  TextColumn get subtotal => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local mirror of `public.pengiriman_pabrik` (2-phase delivery flow)
class LocalPengirimanPabrik extends Table with SyncColumns {
  TextColumn get id => text()();
  TextColumn get kodePengiriman => text().unique()();
  TextColumn get pabrikId => text()();
  TextColumn get platNomor => text()();
  TextColumn get namaSopir => text()();
  DateTimeColumn get tanggalKirim => dateTime()();
  TextColumn get beratDikirimKg => text()();
  TextColumn get beratSampaiKg => text().nullable()();
  TextColumn get beratDitolakKg => text().nullable()();
  TextColumn get persentasePotonganPabrik => text().nullable()();
  TextColumn get hargaJualPerKg => text().nullable()();
  TextColumn get potonganLainnyaRp => text().nullable()();
  TextColumn get potonganSortasiPerKg => text().nullable()();
  TextColumn get beratDiterimaKg => text().nullable()();
  TextColumn get beratBersihKg => text().nullable()();
  TextColumn get susutBuahKg => text().nullable()();
  TextColumn get nilaiPotonganRp => text().nullable()();
  TextColumn get nilaiPotonganSortasiRp => text().nullable()();
  TextColumn get totalNilaiJual => text().nullable()();
  TextColumn get status =>
      text().withDefault(const Constant('berangkat'))(); // 'berangkat' | 'selesai' | 'dibatalkan'
  TextColumn get catatan => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local mirror of `public.pengeluaran`
class LocalPengeluaran extends Table with SyncColumns {
  TextColumn get id => text()();
  DateTimeColumn get tanggalPengeluaran => dateTime()();
  IntColumn get jenisPengeluaranId => integer()();
  TextColumn get keterangan => text().nullable()();
  TextColumn get nominal => text()();
  TextColumn get metodePembayaran =>
      text().withDefault(const Constant('tunai'))(); // 'tunai' | 'non_tunai'
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local mirror of `public.topup_saldo`
class LocalTopupSaldo extends Table with SyncColumns {
  TextColumn get id => text()();
  DateTimeColumn get tanggal => dateTime()();
  TextColumn get nominal => text()();
  TextColumn get keterangan => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
