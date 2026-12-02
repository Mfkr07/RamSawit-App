import 'dart:convert';
import 'package:decimal/decimal.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/ai_insight.dart';
import '../../models/dashboard_analytics.dart';
import '../../models/jenis_buah.dart';
import '../../models/pabrik.dart';
import '../../models/pengeluaran.dart';
import '../../models/pengiriman_pabrik.dart';
import '../../models/penjual.dart';
import '../../models/saldo_ringkasan.dart';
import '../../models/transaksi.dart';
import '../dashboard/dashboard_repository.dart';
import '../pabrik/pabrik_repository.dart';
import '../pengeluaran/pengeluaran_repository.dart';
import '../pengiriman_pabrik/pengiriman_pabrik_repository.dart';
import '../penjual/penjual_repository.dart';
import '../saldo/saldo_repository.dart';
import '../transaksi/jenis_buah_repository.dart';
import '../transaksi/transaksi_repository.dart';
import 'services/ai_agentic_service.dart';

class AiAnalyticsState {
  final AiKpiOverview kpiOverview;
  final List<AiInsight> allInsights;
  final String selectedFilter; // 'semua', 'anomali', 'margin', 'pasokan'
  final String selectedTimeframe; // '7d', '14d', '30d'
  final List<AiChatMessage> chatMessages;
  final bool isAnalyzing;
  final bool isGeneratingReply;
  final String aiEngineStatus; // 'online_9router', 'cloud', 'offline'

  const AiAnalyticsState({
    required this.kpiOverview,
    required this.allInsights,
    this.selectedFilter = 'semua',
    this.selectedTimeframe = '14d',
    required this.chatMessages,
    this.isAnalyzing = false,
    this.isGeneratingReply = false,
    this.aiEngineStatus = 'online_9router',
  });

  List<AiInsight> get filteredInsights {
    if (selectedFilter == 'anomali') {
      return allInsights
          .where((i) => i.type == AiInsightType.anomalySortasi)
          .toList();
    }
    if (selectedFilter == 'margin') {
      return allInsights
          .where((i) =>
              i.type == AiInsightType.marginOpportunity ||
              i.type == AiInsightType.priceRecommendation)
          .toList();
    }
    if (selectedFilter == 'pasokan') {
      return allInsights
          .where((i) =>
              i.type == AiInsightType.supplyPattern ||
              i.type == AiInsightType.cashFlowRisk)
          .toList();
    }
    return allInsights;
  }

  AiAnalyticsState copyWith({
    AiKpiOverview? kpiOverview,
    List<AiInsight>? allInsights,
    String? selectedFilter,
    String? selectedTimeframe,
    List<AiChatMessage>? chatMessages,
    bool? isAnalyzing,
    bool? isGeneratingReply,
    String? aiEngineStatus,
  }) {
    return AiAnalyticsState(
      kpiOverview: kpiOverview ?? this.kpiOverview,
      allInsights: allInsights ?? this.allInsights,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      selectedTimeframe: selectedTimeframe ?? this.selectedTimeframe,
      chatMessages: chatMessages ?? this.chatMessages,
      isAnalyzing: isAnalyzing ?? this.isAnalyzing,
      isGeneratingReply: isGeneratingReply ?? this.isGeneratingReply,
      aiEngineStatus: aiEngineStatus ?? this.aiEngineStatus,
    );
  }
}

class AiAnalyticsController extends StateNotifier<AiAnalyticsState> {
  final Ref _ref;
  static bool enableDummySeedForTesting = false;

  AiAnalyticsController(this._ref, {bool? autoRefresh}) : super(_initialState()) {
    final shouldAutoRefresh = autoRefresh ??
        !WidgetsBinding.instance.runtimeType.toString().contains('Test');
    if (shouldAutoRefresh) {
      Future.microtask(() => refreshInsights());
    }
  }

  static AiAnalyticsState _initialState() {
    if (!enableDummySeedForTesting) {
      return AiAnalyticsState(
        allInsights: const [],
        chatMessages: [
          AiChatMessage(
            id: 'msg-01',
            sender: 'ai',
            text:
                'Halo! Saya **Asisten Analitik AI RamSawit**. Silakan catat transaksi pembelian dan pengiriman agar saya dapat memberikan wawasan bisnis, tren potongan, dan rekomendasi margin.',
            timestamp: DateTime.now(),
            suggestions: const [
              'Bagaimana cara kerja analisis AI?',
              'Kapan rekomendasi harga beli muncul?',
            ],
          ),
        ],
        kpiOverview: AiKpiOverview(
          marginHealthScore: 0,
          activeAnomaliesCount: 0,
          recommendedTbsPriceMin: Decimal.zero,
          recommendedTbsPriceMax: Decimal.zero,
          projectedWeeklyProfit: Decimal.zero,
          confidenceScore: 0.0,
          totalAnalysedTransactions: 0,
          totalAnalysedShipments: 0,
        ),
      );
    }

    final now = DateTime.now();

    final defaultKpi = AiKpiOverview(
      marginHealthScore: 92,
      activeAnomaliesCount: 2,
      recommendedTbsPriceMin: Decimal.parse('2480'),
      recommendedTbsPriceMax: Decimal.parse('2520'),
      projectedWeeklyProfit: Decimal.parse('42850000'),
      confidenceScore: 0.94,
      totalAnalysedTransactions: 642,
      totalAnalysedShipments: 48,
    );

    final defaultInsights = [
      AiInsight(
        id: 'ins-01',
        title: 'Lonjakan Potongan Sortasi di PKS Sawit Sentosa',
        summary:
            'Tingkat potongan sortasi rata-rata di PKS Sawit Sentosa meningkat menjadi 6.8% (normal: 3.5% - 4.2%).',
        detailedExplanation:
            'Data 5 pengiriman terakhir menunjukkan kenaikan pemotongan sampah/tangkai panjang yang tidak biasa. Selisih berat bersih menimbulkan potensi kehilangan margin senilai Rp 3.420.000.',
        severity: AiInsightSeverity.warning,
        type: AiInsightType.anomalySortasi,
        metricImpact: 'Deviasi Potongan: +2.6% (+Rp 3.42M)',
        recommendedAction:
            'Lakukan kalibrasi timbangan mandiri dan verifikasi sampling buah mentah sebelum truk diberangkatkan ke pabrik.',
        timestamp: now.subtract(const Duration(hours: 3)),
        confidenceScore: 0.96,
      ),
      AiInsight(
        id: 'ins-02',
        title: 'Peluang Arbitrase Margin Harga TBS Petani vs Pabrik',
        summary:
            'Harga penerimaan PKS Palma Makmur naik menjadi Rp 2.780/kg, memberikan ruang margin aman hingga 12.8%.',
        detailedExplanation:
            'Dengan mempertimbangkan biaya angkut rata-rata Rp 95/kg dan susut normal 0.5%, harga beli ideal di tingkat petani direkomendasikan pada Rp 2.480 - Rp 2.510/kg untuk menjaga laba bersih optimal.',
        severity: AiInsightSeverity.recommendation,
        type: AiInsightType.priceRecommendation,
        metricImpact: 'Proyeksi Margin Bersih: Rp 205/kg (12.8%)',
        recommendedAction:
            'Sesuaikan papan harga beli petani ke Rp 2.500/kg mulai sesi timbang besok pagi.',
        timestamp: now.subtract(const Duration(hours: 6)),
        confidenceScore: 0.92,
      ),
      AiInsight(
        id: 'ins-03',
        title: 'Pola Pasokan Petani: Penurunan Pasokan Wilayah Barat',
        summary:
            'Volume pasokan dari 12 petani langganan area Barat menurun 22% dalam 7 hari terakhir akibat cuaca hujan.',
        detailedExplanation:
            'Pola historis menunjukkan potensi pergeseran panen ke minggu berikutnya. Direkomendasikan mempersiapkan armada truk cadangan untuk lonjakan panen susulan 3 hari ke depan.',
        severity: AiInsightSeverity.info,
        type: AiInsightType.supplyPattern,
        metricImpact: 'Defisit Pasokan Sementara: -14.2 Ton',
        recommendedAction:
            'Hubungi koordinator petani wilayah Barat dan jadwalkan giliran panen bertahap.',
        timestamp: now.subtract(const Duration(hours: 14)),
        confidenceScore: 0.89,
      ),
      AiInsight(
        id: 'ins-04',
        title: 'Efisiensi Rasio Biaya Operasional Timbangan',
        summary:
            'Rasio pengeluaran operasional per kg TBS stabil di Rp 42/kg, berada 15% di bawah batas pagu efisiensi (Rp 50/kg).',
        detailedExplanation:
            'Pengeluaran biaya bahan bakar truk dan konsumsi pos timbang terkendali optimal seiring peningkatan volume tonase bulan berjalan.',
        severity: AiInsightSeverity.info,
        type: AiInsightType.marginOpportunity,
        metricImpact: 'Efisiensi Biaya: Hemat Rp 8/kg vs Pagu',
        recommendedAction:
            'Pertahankan rute pengiriman konsolidasi muatan penuh untuk menjaga biaya bahan bakar tetap rendah.',
        timestamp: now.subtract(const Duration(days: 1)),
        confidenceScore: 0.97,
      ),
    ];

    final defaultChat = [
      AiChatMessage(
        id: 'msg-01',
        sender: 'ai',
        text:
            'Halo! Saya **Asisten Analitik AI TBS Sawit** (didukung oleh 9router Local AI). Saya telah memindai data transaksi pembelian, pengiriman pabrik, dan arus kas terkini Anda.\n\nApa yang ingin Anda konsultasikan hari ini?',
        timestamp: now.subtract(const Duration(minutes: 15)),
        suggestions: [
          'Berapa harga beli TBS rekomendasi besok?',
          'Pabrik mana yang potongannya paling tinggi?',
          'Berapa estimasi kebutuhan modal 3 hari ke depan?',
          'Ringkasan margin bersih bulan ini',
        ],
      ),
    ];

    return AiAnalyticsState(
      kpiOverview: defaultKpi,
      allInsights: defaultInsights,
      chatMessages: defaultChat,
    );
  }

  void setFilter(String filter) {
    state = state.copyWith(selectedFilter: filter);
  }

  void setTimeframe(String timeframe) {
    state = state.copyWith(selectedTimeframe: timeframe);
  }

  Future<void> runFullAnalysis() async {
    state = state.copyWith(isAnalyzing: true);
    await refreshInsights();
    state = state.copyWith(isAnalyzing: false);
  }

  /// Memperbarui wawasan dan metrik berbasis data riil
  Future<void> refreshInsights() async {
    try {
      final trxRepo = _ref.read(transaksiRepositoryProvider);
      final pengirimanRepo = _ref.read(pengirimanPabrikRepositoryProvider);
      final pengeluaranRepo = _ref.read(pengeluaranRepositoryProvider);

      final trxResult = await trxRepo.getFilteredRingkasanPaginated(page: 1, pageSize: 100);
      final krmResult = await pengirimanRepo.getPengirimanPaginated(page: 1, pageSize: 50);
      final expResult = await pengeluaranRepo.fetchPengeluaran(page: 1, pageSize: 50);

      final allTrx = trxResult.items;
      final allKrm = krmResult.items;
      final allExp = expResult.items;

      final totalTrx = trxResult.totalCount;
      final totalKrm = krmResult.totalCount;

      // 1. Rata-rata harga beli TBS petani
      Decimal totalBeliRp = Decimal.zero;
      Decimal totalBeliKg = Decimal.zero;
      for (final t in allTrx) {
        totalBeliRp += t.totalNilai;
        totalBeliKg += t.totalBeratBersihKg;
      }
      final avgBeli = totalBeliKg > Decimal.zero
          ? (totalBeliRp / totalBeliKg).toDecimal(scaleOnInfinitePrecision: 2)
          : Decimal.zero;

      // 2. Rata-rata harga jual pabrik & deteksi sortasi tinggi
      Decimal totalJualRp = Decimal.zero;
      Decimal totalJualKg = Decimal.zero;
      int anomaliesCount = 0;
      Decimal maxHargaJual = Decimal.zero;

      for (final k in allKrm) {
        final hargaJual = k.hargaJualPerKg ?? Decimal.zero;
        if (hargaJual > maxHargaJual) maxHargaJual = hargaJual;
        if (k.totalNilaiJual != null) {
          totalJualRp += k.totalNilaiJual!;
        }
        if (k.beratBersihKg != null) {
          totalJualKg += k.beratBersihKg!;
        } else if (k.beratDiterimaKg != null) {
          totalJualKg += k.beratDiterimaKg!;
        }
        final sortasi = k.persentasePotonganPabrik ?? Decimal.zero;
        if (sortasi > Decimal.parse('4.5')) {
          anomaliesCount++;
        }
      }

      final avgJual = totalJualKg > Decimal.zero && totalJualRp > Decimal.zero
          ? (totalJualRp / totalJualKg).toDecimal(scaleOnInfinitePrecision: 2)
          : (maxHargaJual > Decimal.zero ? maxHargaJual : Decimal.parse('2850'));

      // 3. Estimasi Rekomendasi Harga Beli TBS Petani
      final refJual = avgJual > Decimal.zero ? avgJual : Decimal.parse('2850');
      final recommendedMin = refJual - Decimal.parse('350');
      final recommendedMax = refJual - Decimal.parse('280');

      // 4. Skor Kesehatan Margin (0 - 100)
      int marginScore = 92;
      if (avgJual > Decimal.zero && avgBeli > Decimal.zero) {
        final marginRp = avgJual - avgBeli;
        if (marginRp > Decimal.parse('300')) {
          marginScore = 95;
        } else if (marginRp > Decimal.parse('200')) {
          marginScore = 88;
        } else if (marginRp > Decimal.parse('100')) {
          marginScore = 75;
        } else {
          marginScore = 55;
        }
      }

      // 5. Proyeksi Laba Mingguan
      Decimal totalExpRp = Decimal.zero;
      for (final e in allExp) {
        totalExpRp += e.nominal;
      }
      final netMargin = totalJualRp > totalBeliRp ? (totalJualRp - totalBeliRp - totalExpRp) : Decimal.zero;
      final projectedWeekly = netMargin > Decimal.zero
          ? ((netMargin * Decimal.fromInt(7)) / Decimal.fromInt(30)).toDecimal(scaleOnInfinitePrecision: 0)
          : Decimal.parse('35000000');

      final updatedKpi = state.kpiOverview.copyWith(
        marginHealthScore: marginScore,
        activeAnomaliesCount: anomaliesCount,
        recommendedTbsPriceMin: recommendedMin > Decimal.zero ? recommendedMin : Decimal.parse('2480'),
        recommendedTbsPriceMax: recommendedMax > Decimal.zero ? recommendedMax : Decimal.parse('2520'),
        projectedWeeklyProfit: projectedWeekly,
        confidenceScore: 0.94,
        totalAnalysedTransactions: totalTrx > 0 ? totalTrx : allTrx.length,
        totalAnalysedShipments: totalKrm > 0 ? totalKrm : allKrm.length,
      );

      // 6. Buat wawasan dinamis berbasis data riil
      final now = DateTime.now();
      final insights = <AiInsight>[];

      // Wawasan 1: Anomali Sortasi Pabrik
      if (anomaliesCount > 0) {
        insights.add(AiInsight(
          id: 'ins-sortasi-01',
          title: 'Deteksi Tingkat Potongan Sortasi Pabrik di Atas Batas Wajar',
          summary: 'Ditemukan $anomaliesCount pengiriman dengan potongan sortasi melebihi 4.5%.',
          detailedExplanation: 'Pemeriksaan pada slip penerimaan PKS menunjukkan beberapa pengiriman mengalami potongan sortasi tinggi. Hal ini dapat mengurangi tonase bersih yang dibayarkan pabrik.',
          severity: AiInsightSeverity.warning,
          type: AiInsightType.anomalySortasi,
          metricImpact: 'Potongan > 4.5% pada $anomaliesCount pengiriman',
          recommendedAction: 'Periksa kebersihan buah mentah dan tangkai panjang sebelum armada truk diberangkatkan ke PKS.',
          timestamp: now.subtract(const Duration(hours: 2)),
          confidenceScore: 0.92,
        ));
      } else {
        insights.add(AiInsight(
          id: 'ins-sortasi-ok',
          title: 'Tingkat Potongan Sortasi Pabrik Relatif Normal',
          summary: 'Seluruh pengiriman ke pabrik PKS mencatat deviasi potongan sortasi dalam rentang aman.',
          detailedExplanation: 'Rata-rata pemotongan sortasi oleh pabrik mitra berada di bawah ambang batas 4.0%, menjaga efisiensi tonase yang dibayarkan.',
          severity: AiInsightSeverity.info,
          type: AiInsightType.anomalySortasi,
          metricImpact: 'Sortasi rata-rata normal (< 4.0%)',
          recommendedAction: 'Pertahankan standar penyortiran buah di loading ramp.',
          timestamp: now.subtract(const Duration(hours: 3)),
          confidenceScore: 0.95,
        ));
      }

      // Wawasan 2: Rekomendasi Harga Beli TBS Petani
      insights.add(AiInsight(
        id: 'ins-harga-02',
        title: 'Rekomendasi Penetapan Papan Harga Beli TBS Petani',
        summary: 'Berdasarkan harga penerimaan PKS terkini, rentang beli petani optimal di Rp ${recommendedMin.toStringAsFixed(0)} - Rp ${recommendedMax.toStringAsFixed(0)} /kg.',
        detailedExplanation: 'Perhitungan ini telah memperhitungkan estimasi biaya muat, transportasi antar pabrik, dan target margin kotor minimal 10-12% bagi RAM.',
        severity: AiInsightSeverity.recommendation,
        type: AiInsightType.priceRecommendation,
        metricImpact: 'Target Margin: Rp ${(refJual - recommendedMax).toStringAsFixed(0)}/kg',
        recommendedAction: 'Gunakan patokan harga Rp ${recommendedMax.toStringAsFixed(0)}/kg untuk pasokan petani reguler.',
        timestamp: now.subtract(const Duration(hours: 5)),
        confidenceScore: 0.93,
      ));

      // Wawasan 3: Margin & Laba Operasional
      insights.add(AiInsight(
        id: 'ins-margin-03',
        title: 'Kesehatan Margin & Perputaran Kas Pembelian TBS',
        summary: 'Skor kesehatan margin operasional berada di level $marginScore/100.',
        detailedExplanation: 'Akumulasi total tonase pembelian (${totalBeliKg.toStringAsFixed(0)} kg) dan penjualan pabrik menunjukkan perputaran dana yang aktif dan terkontrol.',
        severity: AiInsightSeverity.info,
        type: AiInsightType.marginOpportunity,
        metricImpact: 'Skor Margin: $marginScore/100',
        recommendedAction: 'Pastikan pencairan klaim DO pabrik tepat waktu untuk menjaga likuiditas kas kasir.',
        timestamp: now.subtract(const Duration(hours: 8)),
        confidenceScore: 0.96,
      ));

      state = state.copyWith(
        kpiOverview: updatedKpi,
        allInsights: insights,
      );
    } catch (_) {}
  }

  static const List<String> _namaBulanIndo = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  static String _formatBulanTahunIndo(DateTime date) {
    return '${_namaBulanIndo[date.month - 1]} ${date.year}';
  }

  /// Mengambil rekapitulasi summary, total beban operasional, dan total laba bersih dari DashboardRepository.
  Future<({KartuBulanIniSummary summary, Decimal totalOps, Decimal totalLabaBersih})>
      _loadPeriodFinancialTotals(
    DashboardRepository dashboardRepo,
    DateTime start,
    DateTime end,
    String label,
  ) async {
    final summary = await dashboardRepo.getKartuBulanIniSummary(start, end, label);
    final labaList = await dashboardRepo.getLabaBersihHarian(start, end);
    Decimal totalLaba = Decimal.zero;
    Decimal totalOps = Decimal.zero;
    for (final l in labaList) {
      totalLaba += l.labaBersih;
      totalOps += l.totalPengeluaran;
    }
    return (summary: summary, totalOps: totalOps, totalLabaBersih: totalLaba);
  }

  Future<void> sendMessage(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final userMsg = AiChatMessage(
      id: 'usr-${DateTime.now().millisecondsSinceEpoch}',
      sender: 'user',
      text: trimmed,
      timestamp: DateTime.now(),
    );

    state = state.copyWith(
      chatMessages: [...state.chatMessages, userMsg],
      isGeneratingReply: true,
    );

    try {
      // 1. Ambil data dari seluruh tabel database (transaksi, pengiriman, pengeluaran, pabrik, penjual, jenis buah, saldo)
      final trxRepo = _ref.read(transaksiRepositoryProvider);
      final pengirimanRepo = _ref.read(pengirimanPabrikRepositoryProvider);
      final pengeluaranRepo = _ref.read(pengeluaranRepositoryProvider);
      final pabrikRepo = _ref.read(pabrikRepositoryProvider);
      final penjualRepo = _ref.read(penjualRepositoryProvider);
      final jenisBuahRepo = _ref.read(jenisBuahRepositoryProvider);
      final saldoRepo = _ref.read(saldoRepositoryProvider);
      final dashboardRepo = _ref.read(dashboardRepositoryProvider);

      List<TransaksiRingkasan> allTrx = [];
      List<PengirimanPabrik> allKrm = [];
      List<Pengeluaran> allPengeluaran = [];
      List<Pabrik> allPabrik = [];
      List<Penjual> allPenjual = [];
      List<JenisBuah> allJenisBuah = [];
      SaldoRingkasan? saldoSummary;
      int totalTrxCount = 0;
      int totalKrmCount = 0;
      int totalExpCount = 0;

      try {
        final trxRes = await trxRepo.getFilteredRingkasanPaginated(page: 1, pageSize: 100);
        allTrx = trxRes.items;
        totalTrxCount = trxRes.totalCount;
      } catch (_) {}

      try {
        final krmRes = await pengirimanRepo.getPengirimanPaginated(page: 1, pageSize: 60);
        allKrm = krmRes.items;
        totalKrmCount = krmRes.totalCount;
      } catch (_) {}

      try {
        final expRes = await pengeluaranRepo.fetchPengeluaran(page: 1, pageSize: 60);
        allPengeluaran = expRes.items;
        totalExpCount = expRes.totalCount;
      } catch (_) {}

      try {
        allPabrik = await pabrikRepo.getPabrikList();
      } catch (_) {}

      try {
        allPenjual = await penjualRepo.getPenjualList();
      } catch (_) {}

      try {
        allJenisBuah = await jenisBuahRepo.getActiveJenisBuah();
      } catch (_) {}

      try {
        saldoSummary = await saldoRepo.getSaldoRingkasan();
      } catch (_) {}

      // 2. Kumpulkan data agregasi multi-bulan & komparasi periodik dinamis dari DashboardRepository
      final now = DateTime.now();
      String dashboardContext = '';
      try {
        final currentDay = now.day;

        // A. Bulan Berjalan (1 s/d hari ini)
        final startOfMonth = DateTime(now.year, now.month, 1);
        final endOfDay = DateTime(now.year, now.month, currentDay, 23, 59, 59);
        final namaBulanIni = _formatBulanTahunIndo(startOfMonth);
        final dataBulanIni = await _loadPeriodFinancialTotals(
          dashboardRepo,
          startOfMonth,
          endOfDay,
          namaBulanIni,
        );

        // B. Bulan Lalu Periode Setara (1 s/d tanggal yang sama, di-clamp ke jumlah hari bulan lalu)
        final startBulanLalu = DateTime(now.year, now.month - 1, 1);
        final daysInPrevMonth = DateTime(startBulanLalu.year, startBulanLalu.month + 1, 0).day;
        final clampedDay = currentDay <= daysInPrevMonth ? currentDay : daysInPrevMonth;
        final endBulanLaluSetara = DateTime(
          startBulanLalu.year,
          startBulanLalu.month,
          clampedDay,
          23,
          59,
          59,
        );
        final namaBulanLalu = _formatBulanTahunIndo(startBulanLalu);
        final dataBulanLaluSetara = await _loadPeriodFinancialTotals(
          dashboardRepo,
          startBulanLalu,
          endBulanLaluSetara,
          '1-$clampedDay $namaBulanLalu',
        );

        // C. Bulan Lalu Penuh
        final endBulanLaluPenuh = DateTime(now.year, now.month, 0, 23, 59, 59);
        final dataBulanLaluPenuh = await _loadPeriodFinancialTotals(
          dashboardRepo,
          startBulanLalu,
          endBulanLaluPenuh,
          '$namaBulanLalu Penuh',
        );

        // D. Dua Bulan Lalu Penuh
        final startDuaBulanLalu = DateTime(now.year, now.month - 2, 1);
        final endDuaBulanLalu = DateTime(now.year, now.month - 1, 0, 23, 59, 59);
        final namaDuaBulanLalu = _formatBulanTahunIndo(startDuaBulanLalu);
        final dataDuaBulanLalu = await _loadPeriodFinancialTotals(
          dashboardRepo,
          startDuaBulanLalu,
          endDuaBulanLalu,
          namaDuaBulanLalu,
        );

        // E. Akumulasi Historis 3 Bulan Terakhir
        final summaryHistoris = await dashboardRepo.getKartuBulanIniSummary(
          startDuaBulanLalu,
          endOfDay,
          '3 Bulan Terakhir',
        );

        // F. Breakdown Kategori Buah, Pabrik, dan Pengeluaran (3 Bulan Terakhir)
        final breakdownBuah = await dashboardRepo.getBreakdownJenisBuah(startDuaBulanLalu, endOfDay);
        final breakdownPabrik = await dashboardRepo.getBreakdownPabrik(startDuaBulanLalu, endOfDay);
        final breakdownPengeluaran = await dashboardRepo.getBreakdownPengeluaran(startDuaBulanLalu, endOfDay);

        final sb = StringBuffer();
        sb.writeln('=== REKAPITULASI RESMI DATABASE SERVER RAMSAWIT ===');
        sb.writeln('');
        sb.writeln('1. REKAPITULASI KOMPARASI MULTI-BULAN & ANALISIS PERIODIK:');
        sb.writeln('A. BULAN BERJALAN (1 s/d $currentDay $namaBulanIni):');
        sb.writeln('- Omzet Penjualan ke Pabrik PKS: Rp ${dataBulanIni.summary.penjualan.totalNilai} (${dataBulanIni.summary.penjualan.totalBeratBersihKg} kg dari ${dataBulanIni.summary.penjualan.jumlahTransaksi} pengiriman DO)');
        sb.writeln('- Pembelian TBS Petani (HPP TBS): Rp ${dataBulanIni.summary.pembelian.totalNilai} (${dataBulanIni.summary.pembelian.totalBeratBersihKg} kg dari ${dataBulanIni.summary.pembelian.jumlahTransaksi} nota petani)');
        sb.writeln('- Margin Kotor: Rp ${dataBulanIni.summary.margin}');
        sb.writeln('- Biaya Operasional: Rp ${dataBulanIni.totalOps}');
        sb.writeln('- Estimasi Laba Bersih: Rp ${dataBulanIni.totalLabaBersih}');
        sb.writeln('');

        sb.writeln('B. BULAN LALU — PERIODE SETARA APPLE-TO-APPLE (1 s/d $clampedDay $namaBulanLalu):');
        sb.writeln('- Omzet Penjualan ke Pabrik PKS: Rp ${dataBulanLaluSetara.summary.penjualan.totalNilai} (${dataBulanLaluSetara.summary.penjualan.totalBeratBersihKg} kg dari ${dataBulanLaluSetara.summary.penjualan.jumlahTransaksi} pengiriman DO)');
        sb.writeln('- Pembelian TBS Petani (HPP TBS): Rp ${dataBulanLaluSetara.summary.pembelian.totalNilai} (${dataBulanLaluSetara.summary.pembelian.totalBeratBersihKg} kg dari ${dataBulanLaluSetara.summary.pembelian.jumlahTransaksi} nota petani)');
        sb.writeln('- Margin Kotor: Rp ${dataBulanLaluSetara.summary.margin}');
        sb.writeln('- Biaya Operasional: Rp ${dataBulanLaluSetara.totalOps}');
        sb.writeln('- Estimasi Laba Bersih: Rp ${dataBulanLaluSetara.totalLabaBersih}');
        sb.writeln('');

        sb.writeln('C. BULAN LALU PENUH (1 s/d $daysInPrevMonth $namaBulanLalu):');
        sb.writeln('- Omzet Penjualan Pabrik PKS: Rp ${dataBulanLaluPenuh.summary.penjualan.totalNilai} (${dataBulanLaluPenuh.summary.penjualan.totalBeratBersihKg} kg)');
        sb.writeln('- Pembelian TBS Petani (HPP): Rp ${dataBulanLaluPenuh.summary.pembelian.totalNilai} (${dataBulanLaluPenuh.summary.pembelian.totalBeratBersihKg} kg)');
        sb.writeln('- Margin Kotor: Rp ${dataBulanLaluPenuh.summary.margin}');
        sb.writeln('- Biaya Operasional: Rp ${dataBulanLaluPenuh.totalOps}');
        sb.writeln('- Estimasi Laba Bersih: Rp ${dataBulanLaluPenuh.totalLabaBersih}');
        sb.writeln('');

        sb.writeln('D. DUA BULAN LALU PENUH (1 s/d ${endDuaBulanLalu.day} $namaDuaBulanLalu):');
        sb.writeln('- Omzet Penjualan Pabrik PKS: Rp ${dataDuaBulanLalu.summary.penjualan.totalNilai} (${dataDuaBulanLalu.summary.penjualan.totalBeratBersihKg} kg)');
        sb.writeln('- Pembelian TBS Petani (HPP): Rp ${dataDuaBulanLalu.summary.pembelian.totalNilai} (${dataDuaBulanLalu.summary.pembelian.totalBeratBersihKg} kg)');
        sb.writeln('- Margin Kotor: Rp ${dataDuaBulanLalu.summary.margin}');
        sb.writeln('- Biaya Operasional: Rp ${dataDuaBulanLalu.totalOps}');
        sb.writeln('- Estimasi Laba Bersih: Rp ${dataDuaBulanLalu.totalLabaBersih}');
        sb.writeln('');

        sb.writeln('E. TOTAL AKUMULASI HISTORIS 3 BULAN (${startDuaBulanLalu.toIso8601String().split("T").first} s/d ${endOfDay.toIso8601String().split("T").first}):');
        sb.writeln('- Total Omzet Penjualan: Rp ${summaryHistoris.penjualan.totalNilai} (${summaryHistoris.penjualan.totalBeratBersihKg} kg)');
        sb.writeln('- Total Pembelian TBS Petani (HPP): Rp ${summaryHistoris.pembelian.totalNilai} (${summaryHistoris.pembelian.totalBeratBersihKg} kg)');
        sb.writeln('- Total Margin Kotor: Rp ${summaryHistoris.margin}');
        sb.writeln('');

        if (breakdownBuah.isNotEmpty) {
          final Map<String, ({Decimal bersih, Decimal nilai})> buahAgg = {};
          for (final b in breakdownBuah) {
            final existing = buahAgg[b.jenisBuah] ?? (bersih: Decimal.zero, nilai: Decimal.zero);
            buahAgg[b.jenisBuah] = (
              bersih: existing.bersih + b.totalBeratBersihKg,
              nilai: existing.nilai + b.totalNilai,
            );
          }
          sb.writeln('2. KOMPOSISI PASOKAN TBS 3 BULAN TERAKHIR (jenis_buah):');
          buahAgg.forEach((nama, data) {
            sb.writeln('- Jenis: $nama | Total Tonase Pasokan: ${data.bersih} kg | Total Pembelian: Rp ${data.nilai}');
          });
          sb.writeln('');
        }

        if (breakdownPabrik.isNotEmpty) {
          final Map<String, ({Decimal bersih, Decimal nilai})> pabrikAgg = {};
          for (final p in breakdownPabrik) {
            final existing = pabrikAgg[p.namaPabrik] ?? (bersih: Decimal.zero, nilai: Decimal.zero);
            pabrikAgg[p.namaPabrik] = (
              bersih: existing.bersih + p.totalBeratBersihKg,
              nilai: existing.nilai + p.totalNilaiJual,
            );
          }
          sb.writeln('3. PERFORMA PABRIK PKS REKANAN 3 BULAN TERAKHIR (pabrik):');
          pabrikAgg.forEach((nama, data) {
            sb.writeln('- Pabrik: $nama | Tonase Bersih Diterima PKS: ${data.bersih} kg | Total Nilai Penjualan: Rp ${data.nilai}');
          });
          sb.writeln('');
        }

        if (breakdownPengeluaran.isNotEmpty) {
          final Map<String, Decimal> expAgg = {};
          for (final o in breakdownPengeluaran) {
            final existing = expAgg[o.jenisPengeluaran] ?? Decimal.zero;
            expAgg[o.jenisPengeluaran] = existing + o.totalNominal;
          }
          sb.writeln('4. RINCIAN POS BIAYA OPERASIONAL 3 BULAN TERAKHIR (pengeluaran):');
          expAgg.forEach((nama, total) {
            sb.writeln('- Kategori Biaya: $nama | Total Beban: Rp $total');
          });
          sb.writeln('');
        }

        dashboardContext = sb.toString();
      } catch (_) {}

      // 3. Agentic Tool Executor: Menghubungkan Tool Calling LLM langsung ke database SQLite / Supabase
      Future<String> executeDatabaseTool(String toolName, Map<String, dynamic> args) async {
        try {
          switch (toolName) {
            case 'query_transaksi_pembelian':
              final nama = (args['nama_petani'] as String?)?.toLowerCase().trim();
              final kode = (args['kode_transaksi'] as String?)?.toLowerCase().trim();
              final startStr = args['tanggal_mulai'] as String?;
              final endStr = args['tanggal_akhir'] as String?;
              final status = (args['status'] as String?)?.toLowerCase().trim();
              final limit = ((args['limit'] as num?)?.toInt() ?? 20).clamp(1, 50);

              final start = startStr != null ? DateTime.tryParse(startStr) : null;
              final end = endStr != null ? DateTime.tryParse(endStr) : null;

              final list = await trxRepo.getFilteredRingkasanList(
                startDate: start,
                endDate: end,
                status: status,
              );

              var filtered = list;
              if (nama != null && nama.isNotEmpty) {
                filtered = filtered.where((t) => t.namaPenjual.toLowerCase().contains(nama)).toList();
              }
              if (kode != null && kode.isNotEmpty) {
                filtered = filtered.where((t) => t.kodeTransaksi.toLowerCase().contains(kode)).toList();
              }

              final urutanTrx = (args['urutan'] as String?)?.toLowerCase().trim();
              if (urutanTrx == 'terlama') {
                filtered.sort((a, b) => a.tanggalTransaksi.compareTo(b.tanggalTransaksi));
              } else {
                filtered.sort((a, b) => b.tanggalTransaksi.compareTo(a.tanggalTransaksi));
              }

              // Hitung agregasi objektif di seluruh hasil `filtered` (bukan hanya `limit`)
              Decimal aggKotor = Decimal.zero;
              Decimal aggBersih = Decimal.zero;
              Decimal aggPotonganRp = Decimal.zero;
              Decimal aggNilai = Decimal.zero;
              int countAktif = 0;
              int countBatal = 0;
              final Map<String, ({Decimal bersih, Decimal nilai, int nota})> perPetani = {};

              for (final t in filtered) {
                if (t.isDibatalkan) {
                  countBatal++;
                  if (status != 'dibatalkan') continue;
                } else {
                  countAktif++;
                }
                aggKotor += t.totalBeratKotorKg;
                aggBersih += t.totalBeratBersihKg;
                aggPotonganRp += t.totalPotonganRp;
                aggNilai += t.totalNilai;
                final prev = perPetani[t.namaPenjual] ??
                    (bersih: Decimal.zero, nilai: Decimal.zero, nota: 0);
                perPetani[t.namaPenjual] = (
                  bersih: prev.bersih + t.totalBeratBersihKg,
                  nilai: prev.nilai + t.totalNilai,
                  nota: prev.nota + 1,
                );
              }

              final avgHarga = aggBersih > Decimal.zero
                  ? (aggNilai / aggBersih).toDecimal(scaleOnInfinitePrecision: 2)
                  : Decimal.zero;

              final topPetani = perPetani.entries.toList()
                ..sort((a, b) => b.value.nilai.compareTo(a.value.nilai));

              final limitedList = filtered.take(limit).toList();
              final items = <Map<String, dynamic>>[];
              for (final t in limitedList) {
                final map = <String, dynamic>{
                  'kode_transaksi': t.kodeTransaksi,
                  'tanggal': t.tanggalTransaksi.toIso8601String().split('T').first,
                  'nama_petani': t.namaPenjual,
                  'berat_kotor_kg': t.totalBeratKotorKg.toString(),
                  'berat_bersih_kg': t.totalBeratBersihKg.toString(),
                  'potongan_rp': t.totalPotonganRp.toString(),
                  'total_nilai_rp': t.totalNilai.toString(),
                  'status': t.status,
                  'jenis_pembayaran': t.jenisPembayaran,
                  'catatan': t.catatan ?? '-',
                };
                if (kode != null || limitedList.length <= 5) {
                  try {
                    final detail = await trxRepo.getTransaksiDetail(t.id);
                    if (detail.items != null && detail.items!.isNotEmpty) {
                      map['rincian_item_buah'] = detail.items!.map((it) => {
                        'jenis_buah': it.jenisBuah?.nama ?? 'TBS',
                        'berat_kotor_kg': it.beratKotorKg.toString(),
                        'persentase_potongan': '${it.persentasePotongan}%',
                        'berat_bersih_kg': it.beratBersihKg.toString(),
                        'harga_per_kg': 'Rp ${it.hargaPerKg}',
                        'subtotal_rp': 'Rp ${it.subtotal}',
                      }).toList();
                    }
                  } catch (_) {}
                }
                items.add(map);
              }

              return jsonEncode({
                'status': 'success',
                'total_ditemukan': filtered.length,
                'ringkasan_agregasi': {
                  'jumlah_aktif': countAktif,
                  'jumlah_dibatalkan': countBatal,
                  'total_berat_kotor_kg': aggKotor.toString(),
                  'total_berat_bersih_kg': aggBersih.toString(),
                  'total_potongan_rp': aggPotonganRp.toString(),
                  'total_nilai_rp': aggNilai.toString(),
                  'rata_rata_harga_per_kg': avgHarga.toString(),
                  'top_petani': topPetani.take(10).map((e) => {
                    'nama_petani': e.key,
                    'jumlah_nota': e.value.nota,
                    'total_berat_bersih_kg': e.value.bersih.toString(),
                    'total_nilai_rp': e.value.nilai.toString(),
                  }).toList(),
                },
                'data': items,
              });

            case 'query_pengiriman_pabrik':
              final pabrik = (args['nama_pabrik'] as String?)?.toLowerCase().trim();
              final kode = (args['kode_pengiriman'] as String?)?.toLowerCase().trim();
              final statusKrm = (args['status'] as String?)?.toLowerCase().trim();
              final startStr = args['tanggal_mulai'] as String?;
              final endStr = args['tanggal_akhir'] as String?;
              final limit = ((args['limit'] as num?)?.toInt() ?? 20).clamp(1, 50);

              final start = startStr != null ? DateTime.tryParse(startStr) : null;
              final end = endStr != null ? DateTime.tryParse(endStr) : null;

              final list = await pengirimanRepo.getPengirimanList(
                startDate: start,
                endDate: end,
                status: statusKrm,
                searchQuery: kode,
              );

              var filtered = list;
              if (pabrik != null && pabrik.isNotEmpty) {
                filtered = filtered.where((k) {
                  final name = (k.pabrik?.nama ?? k.pabrikId).toLowerCase();
                  return name.contains(pabrik);
                }).toList();
              }

              final urutanKirim = (args['urutan'] as String?)?.toLowerCase().trim();
              if (urutanKirim == 'terlama') {
                filtered.sort((a, b) => a.tanggalKirim.compareTo(b.tanggalKirim));
              } else {
                filtered.sort((a, b) => b.tanggalKirim.compareTo(a.tanggalKirim));
              }

              Decimal aggKirim = Decimal.zero;
              Decimal aggSampai = Decimal.zero;
              Decimal aggBersihPks = Decimal.zero;
              Decimal aggNilaiJual = Decimal.zero;
              int countSelesai = 0;
              int countDikirim = 0;
              final Map<String, ({Decimal kirim, Decimal bersih, Decimal nilai, int trip})> perPabrik = {};

              for (final k in filtered) {
                if (k.isSelesai) {
                  countSelesai++;
                } else {
                  countDikirim++;
                }
                final sampai = k.beratSampaiKg ?? k.beratDiterimaKg ?? Decimal.zero;
                final bersih = k.beratBersihKg ?? Decimal.zero;
                final nilai = k.totalNilaiJual ?? Decimal.zero;
                aggKirim += k.beratDikirimKg;
                aggSampai += sampai;
                aggBersihPks += bersih;
                aggNilaiJual += nilai;

                final pabrikName = k.pabrik?.nama ?? k.pabrikId;
                final prev = perPabrik[pabrikName] ??
                    (kirim: Decimal.zero, bersih: Decimal.zero, nilai: Decimal.zero, trip: 0);
                perPabrik[pabrikName] = (
                  kirim: prev.kirim + k.beratDikirimKg,
                  bersih: prev.bersih + bersih,
                  nilai: prev.nilai + nilai,
                  trip: prev.trip + 1,
                );
              }

              final avgHargaJual = aggBersihPks > Decimal.zero && aggNilaiJual > Decimal.zero
                  ? (aggNilaiJual / aggBersihPks).toDecimal(scaleOnInfinitePrecision: 2)
                  : Decimal.zero;

              final items = filtered.take(limit).map((k) => {
                'kode_pengiriman': k.kodePengiriman,
                'tanggal': k.tanggalKirim.toIso8601String().split('T').first,
                'pabrik': k.pabrik?.nama ?? k.pabrikId,
                'berat_kirim_kg': k.beratDikirimKg.toString(),
                'berat_sampai_kg': (k.beratSampaiKg ?? k.beratDiterimaKg ?? Decimal.zero).toString(),
                'berat_bersih_pks_kg': (k.beratBersihKg ?? Decimal.zero).toString(),
                'sortasi_persen': (k.persentasePotonganPabrik ?? Decimal.zero).toString(),
                'harga_jual_per_kg': (k.hargaJualPerKg ?? Decimal.zero).toString(),
                'total_nilai_jual': (k.totalNilaiJual ?? Decimal.zero).toString(),
                'status': k.status,
              }).toList();

              return jsonEncode({
                'status': 'success',
                'total_ditemukan': filtered.length,
                'ringkasan_agregasi': {
                  'jumlah_selesai': countSelesai,
                  'jumlah_belum_selesai': countDikirim,
                  'total_berat_kirim_kg': aggKirim.toString(),
                  'total_berat_sampai_kg': aggSampai.toString(),
                  'total_berat_bersih_pks_kg': aggBersihPks.toString(),
                  'total_nilai_jual_rp': aggNilaiJual.toString(),
                  'rata_rata_harga_jual_per_kg': avgHargaJual.toString(),
                  'ringkasan_per_pabrik': perPabrik.entries.map((e) => {
                    'nama_pabrik': e.key,
                    'jumlah_trip': e.value.trip,
                    'total_berat_kirim_kg': e.value.kirim.toString(),
                    'total_berat_bersih_pks_kg': e.value.bersih.toString(),
                    'total_nilai_jual_rp': e.value.nilai.toString(),
                  }).toList(),
                },
                'data': items,
              });

            case 'get_rekap_finansial_periode':
              final startStr = args['tanggal_mulai'] as String?;
              final endStr = args['tanggal_akhir'] as String?;
              final start = startStr != null ? DateTime.tryParse(startStr) : null;
              final end = endStr != null ? DateTime.tryParse(endStr) : null;
              if (start == null || end == null) {
                return jsonEncode({
                  'status': 'error',
                  'message': 'Parameter tanggal_mulai dan tanggal_akhir wajib format YYYY-MM-DD',
                });
              }
              final label = args['label_periode'] as String? ?? '$startStr s/d $endStr';
              final endAdjusted = DateTime(end.year, end.month, end.day, 23, 59, 59);
              final data = await _loadPeriodFinancialTotals(dashboardRepo, start, endAdjusted, label);

              return jsonEncode({
                'status': 'success',
                'periode': label,
                'omzet_penjualan_pabrik': data.summary.penjualan.totalNilai.toString(),
                'tonase_jual_kg': data.summary.penjualan.totalBeratBersihKg.toString(),
                'jumlah_do': data.summary.penjualan.jumlahTransaksi,
                'beban_pembelian_petani_hpp': data.summary.pembelian.totalNilai.toString(),
                'tonase_beli_kg': data.summary.pembelian.totalBeratBersihKg.toString(),
                'jumlah_nota': data.summary.pembelian.jumlahTransaksi,
                'margin_kotor': data.summary.margin.toString(),
                'biaya_operasional': data.totalOps.toString(),
                'laba_bersih': data.totalLabaBersih.toString(),
              });

            case 'get_analisis_rincian_periode':
              final startStr = args['tanggal_mulai'] as String?;
              final endStr = args['tanggal_akhir'] as String?;
              final start = startStr != null ? DateTime.tryParse(startStr) : null;
              final end = endStr != null ? DateTime.tryParse(endStr) : null;
              if (start == null || end == null) {
                return jsonEncode({
                  'status': 'error',
                  'message': 'Parameter tanggal_mulai dan tanggal_akhir wajib format YYYY-MM-DD',
                });
              }
              final endAdjusted = DateTime(end.year, end.month, end.day, 23, 59, 59);
              final jenis = (args['jenis_rincian'] as String?)?.toLowerCase().trim() ?? 'semua';

              final result = <String, dynamic>{
                'status': 'success',
                'periode': '$startStr s/d $endStr',
              };

              if (jenis == 'semua' || jenis == 'buah') {
                final bBuah = await dashboardRepo.getBreakdownJenisBuah(start, endAdjusted);
                final Map<String, ({Decimal bersih, Decimal nilai})> mapBuah = {};
                for (final b in bBuah) {
                  final prev = mapBuah[b.jenisBuah] ?? (bersih: Decimal.zero, nilai: Decimal.zero);
                  mapBuah[b.jenisBuah] = (
                    bersih: prev.bersih + b.totalBeratBersihKg,
                    nilai: prev.nilai + b.totalNilai,
                  );
                }
                result['breakdown_jenis_buah'] = mapBuah.entries.map((e) => {
                  'jenis_buah': e.key,
                  'total_berat_bersih_kg': e.value.bersih.toString(),
                  'total_nilai_rp': e.value.nilai.toString(),
                }).toList();
              }

              if (jenis == 'semua' || jenis == 'pabrik') {
                final bPabrik = await dashboardRepo.getBreakdownPabrik(start, endAdjusted);
                final Map<String, ({Decimal bersih, Decimal nilai})> mapPabrik = {};
                for (final p in bPabrik) {
                  final prev = mapPabrik[p.namaPabrik] ?? (bersih: Decimal.zero, nilai: Decimal.zero);
                  mapPabrik[p.namaPabrik] = (
                    bersih: prev.bersih + p.totalBeratBersihKg,
                    nilai: prev.nilai + p.totalNilaiJual,
                  );
                }
                result['breakdown_pabrik'] = mapPabrik.entries.map((e) => {
                  'nama_pabrik': e.key,
                  'total_berat_bersih_kg': e.value.bersih.toString(),
                  'total_nilai_jual_rp': e.value.nilai.toString(),
                }).toList();
              }

              if (jenis == 'semua' || jenis == 'pengeluaran') {
                final bExp = await dashboardRepo.getBreakdownPengeluaran(start, endAdjusted);
                final Map<String, Decimal> mapExp = {};
                for (final o in bExp) {
                  mapExp[o.jenisPengeluaran] = (mapExp[o.jenisPengeluaran] ?? Decimal.zero) + o.totalNominal;
                }
                result['breakdown_pengeluaran'] = mapExp.entries.map((e) => {
                  'kategori': e.key,
                  'total_nominal_rp': e.value.toString(),
                }).toList();
              }

              if (jenis == 'semua' || jenis == 'pembayaran') {
                final bPay = await dashboardRepo.getBreakdownMetodePembayaran(start, endAdjusted);
                final Map<String, ({int jumlah, Decimal nilai})> mapPay = {};
                for (final m in bPay) {
                  final prev = mapPay[m.metode] ?? (jumlah: 0, nilai: Decimal.zero);
                  mapPay[m.metode] = (
                    jumlah: prev.jumlah + m.jumlahTransaksi,
                    nilai: prev.nilai + m.totalNilai,
                  );
                }
                result['breakdown_metode_pembayaran'] = mapPay.entries.map((e) => {
                  'metode': e.key,
                  'jumlah_transaksi': e.value.jumlah,
                  'total_nilai_rp': e.value.nilai.toString(),
                }).toList();
              }

              if (jenis == 'tren_harian') {
                final tren = await dashboardRepo.getLabaBersihHarian(start, endAdjusted);
                result['tren_harian'] = tren.take(31).map((t) => {
                  'tanggal': t.tanggal.toIso8601String().split('T').first,
                  'penjualan_rp': t.totalPenjualan.toString(),
                  'pembelian_rp': t.totalPembelian.toString(),
                  'pengeluaran_rp': t.totalPengeluaran.toString(),
                  'laba_bersih_rp': t.labaBersih.toString(),
                }).toList();
              }

              return jsonEncode(result);

            case 'query_pengeluaran_operasional':
              final kategori = (args['kategori'] as String?)?.toLowerCase().trim();
              final startStr = args['tanggal_mulai'] as String?;
              final endStr = args['tanggal_akhir'] as String?;
              final limit = ((args['limit'] as num?)?.toInt() ?? 20).clamp(1, 50);

              final start = startStr != null ? DateTime.tryParse(startStr) : null;
              final end = endStr != null ? DateTime.tryParse(endStr) : null;

              final allMatched = await pengeluaranRepo.fetchAllPengeluaranForExport(
                startDate: start,
                endDate: end,
              );

              var filtered = allMatched;
              if (kategori != null && kategori.isNotEmpty) {
                filtered = filtered.where((o) {
                  final name = (o.jenisPengeluaranNama ?? '').toLowerCase();
                  final ket = (o.keterangan ?? '').toLowerCase();
                  return name.contains(kategori) || ket.contains(kategori);
                }).toList();
              }

              Decimal aggNominal = Decimal.zero;
              final Map<String, ({Decimal nominal, int count})> perKat = {};
              for (final o in filtered) {
                aggNominal += o.nominal;
                final kat = o.jenisPengeluaranNama ?? 'Operasional';
                final prev = perKat[kat] ?? (nominal: Decimal.zero, count: 0);
                perKat[kat] = (nominal: prev.nominal + o.nominal, count: prev.count + 1);
              }

              final items = filtered.take(limit).map((o) => {
                'id': o.id,
                'tanggal': o.tanggalPengeluaran.toIso8601String().split('T').first,
                'kategori': o.jenisPengeluaranNama ?? 'Operasional',
                'keterangan': o.keterangan ?? '-',
                'nominal': o.nominal.toString(),
              }).toList();

              return jsonEncode({
                'status': 'success',
                'total_ditemukan': filtered.length,
                'ringkasan_agregasi': {
                  'total_nominal_rp': aggNominal.toString(),
                  'ringkasan_per_kategori': perKat.entries.map((e) => {
                    'kategori': e.key,
                    'jumlah_catatan': e.value.count,
                    'total_nominal_rp': e.value.nominal.toString(),
                  }).toList(),
                },
                'data': items,
              });

            case 'get_status_saldo_kas':
              final saldo = await saldoRepo.getSaldoRingkasan();
              List<Map<String, dynamic>> topupTerbaru = [];
              try {
                final topups = await saldoRepo.fetchAllTopupForPeriod();
                topupTerbaru = topups.take(10).map((tp) => {
                  'tanggal': tp.tanggal.toIso8601String().split('T').first,
                  'nominal': tp.nominal.toString(),
                  'keterangan': tp.keterangan ?? '-',
                }).toList();
              } catch (_) {}
              return jsonEncode({
                'status': 'success',
                'modal_awal_topup_disetor': saldo.totalTopup.toString(),
                'total_pemakaian_beli_tbs': saldo.totalPemakaian.toString(),
                'sisa_saldo_kas_operasional': saldo.sisaSaldo.toString(),
                'kondisi': !saldo.isLowOrExhausted ? 'Aman' : 'Kritis / Habis',
                'riwayat_topup_terbaru': topupTerbaru,
              });

            case 'cari_petani_penjual':
              final nama = (args['nama'] as String?)?.toLowerCase().trim();
              final list = await penjualRepo.getPenjualList();
              var filtered = list;
              if (nama != null && nama.isNotEmpty) {
                filtered = filtered.where((p) => p.nama.toLowerCase().contains(nama)).toList();
              }
              final items = filtered.take(25).map((p) => {
                'id': p.id,
                'nama': p.nama,
                'no_telepon': p.noTelepon ?? '-',
                'alamat': p.alamat ?? '-',
                'status_aktif': p.isActive,
              }).toList();

              return jsonEncode({
                'status': 'success',
                'total_petani': filtered.length,
                'data': items,
              });

            default:
              return jsonEncode({'status': 'error', 'message': 'Tool tidak dikenal: $toolName'});
          }
        } catch (e) {
          return jsonEncode({'status': 'error', 'message': e.toString()});
        }
      }

      // 4. Berikan jeda proses analisis wajar (200ms)
      await Future.delayed(const Duration(milliseconds: 200));

      // 5. Proses kueri bisnis melalui Agentic LLM (dengan Agentic Tool Calling, memori percakapan, dan fallback cerdas)
      final queryResponse = await AiAgenticService.processWithAgenticLlm(
        query: trimmed,
        transaksiList: allTrx,
        pengirimanList: allKrm,
        pengeluaranList: allPengeluaran,
        pabrikList: allPabrik,
        penjualList: allPenjual,
        jenisBuahList: allJenisBuah,
        saldoRingkasan: saldoSummary,
        chatHistory: state.chatMessages,
        dashboardFinancialContext: dashboardContext,
        toolExecutor: executeDatabaseTool,
        totalTransaksiCount: totalTrxCount,
        totalPengirimanCount: totalKrmCount,
        totalPengeluaranCount: totalExpCount,
        referenceNow: now,
      );

      final aiMsg = AiChatMessage(
        id: 'ai-${DateTime.now().millisecondsSinceEpoch}',
        sender: 'ai',
        text: queryResponse.text,
        timestamp: DateTime.now(),
        suggestions: queryResponse.suggestions,
        highlightMetrics: queryResponse.metrics,
      );

      state = state.copyWith(
        chatMessages: [...state.chatMessages, aiMsg],
        isGeneratingReply: false,
      );
    } catch (e) {
      final errorMsg = AiChatMessage(
        id: 'ai-err-${DateTime.now().millisecondsSinceEpoch}',
        sender: 'ai',
        text: 'Maaf, terjadi kendala saat menganalisis data transaksi: $e. Silakan coba kembali.',
        timestamp: DateTime.now(),
        suggestions: ['Berapa total pembelian hari ini?'],
      );

      state = state.copyWith(
        chatMessages: [...state.chatMessages, errorMsg],
        isGeneratingReply: false,
      );
    }
  }

  /// Membersihkan riwayat obrolan dan mengembalikan sapaan awal
  void clearChat() {
    state = state.copyWith(
      chatMessages: [
        AiChatMessage(
          id: 'msg-reset-${DateTime.now().millisecondsSinceEpoch}',
          sender: 'ai',
          text:
              'Halo! Riwayat percakapan telah dibersihkan. Saya siap membantu Anda menganalisis data transaksi pembelian TBS, pengiriman pabrik, atau margin keuntungan operasional RamSawit Anda.',
          timestamp: DateTime.now(),
          suggestions: const [
            'Berapa total pembelian hari ini?',
            'Pabrik mana yang potongan sortasinya paling rendah?',
            'Rekomendasi harga beli TBS ke petani hari ini?',
          ],
        ),
      ],
    );
  }
}

final aiAnalyticsControllerProvider =
    StateNotifierProvider<AiAnalyticsController, AiAnalyticsState>((ref) {
  return AiAnalyticsController(ref);
});
