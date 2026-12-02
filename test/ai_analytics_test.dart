import 'dart:convert';
import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:transaksi_sawit_app/core/services/ai_endpoint_config_service.dart';
import 'package:transaksi_sawit_app/features/ai_analytics/ai_analytics_controller.dart';
import 'package:transaksi_sawit_app/features/ai_analytics/services/ai_agentic_service.dart';
import 'package:transaksi_sawit_app/features/ai_analytics/widgets/ai_insight_card.dart';
import 'package:transaksi_sawit_app/features/ai_analytics/widgets/ai_kpi_overview_card.dart';
import 'package:transaksi_sawit_app/features/dashboard/widgets/ai_quick_insight_banner.dart';
import 'package:transaksi_sawit_app/models/ai_insight.dart';
import 'package:transaksi_sawit_app/models/transaksi.dart';

void main() {
  setUpAll(() {
    AiAnalyticsController.enableDummySeedForTesting = true;
  });

  group('Fase 2: Analytic AI - Model & Controller Tests', () {
    test('1. Model AiInsight & AiKpiOverview inisialisasi dengan benar', () {
      final now = DateTime.now();
      final insight = AiInsight(
        id: 'test-1',
        title: 'Test Anomali',
        summary: 'Ringkasan test anomali sortasi',
        detailedExplanation: 'Penjelasan mendalam',
        severity: AiInsightSeverity.warning,
        type: AiInsightType.anomalySortasi,
        metricImpact: '+2.5% potongan',
        recommendedAction: 'Lakukan kalibrasi timbangan',
        timestamp: now,
      );

      expect(insight.typeLabel, equals('Anomali Sortasi Pabrik'));
      expect(insight.severityLabel, equals('PERINGATAN'));
      expect(insight.confidenceScore, equals(0.95));

      final kpi = AiKpiOverview(
        marginHealthScore: 90,
        activeAnomaliesCount: 2,
        recommendedTbsPriceMin: Decimal.parse('2400'),
        recommendedTbsPriceMax: Decimal.parse('2500'),
        projectedWeeklyProfit: Decimal.parse('35000000'),
        confidenceScore: 0.93,
        totalAnalysedTransactions: 500,
        totalAnalysedShipments: 40,
      );

      expect(kpi.marginHealthScore, equals(90));
      expect(kpi.recommendedTbsPriceMin, equals(Decimal.parse('2400')));
    });

    test('2. AiAnalyticsController memfilter wawasan dan merespons pertanyaan chat',
        () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final controller =
          container.read(aiAnalyticsControllerProvider.notifier);
      var state = container.read(aiAnalyticsControllerProvider);

      expect(state.allInsights.isNotEmpty, isTrue);
      expect(state.selectedFilter, equals('semua'));
      expect(state.filteredInsights.length, equals(state.allInsights.length));

      // Test Filter
      controller.setFilter('anomali');
      state = container.read(aiAnalyticsControllerProvider);
      expect(state.selectedFilter, equals('anomali'));
      expect(
        state.filteredInsights
            .every((i) => i.type == AiInsightType.anomalySortasi),
        isTrue,
      );

      // Test Chat Interaction
      await controller.sendMessage('Berapa harga beli TBS rekomendasi besok?');
      state = container.read(aiAnalyticsControllerProvider);

      expect(state.chatMessages.length, greaterThanOrEqualTo(2));
      final lastMsg = state.chatMessages.last;
      expect(lastMsg.sender, equals('ai'));
      expect(lastMsg.text.contains('Rekomendasi Harga Beli'), isTrue);
    });

    test('2.1. AiAgenticService.sanitizeAiText membersihkan notasi LaTeX mentah', () {
      const rawLatex1 = r'$\text{Rp } 2.838.929.510,18 - \text{Rp } 867.118.933 = \mathbf{\text{Rp } 1.971.810.577,18}$';
      final clean1 = AiAgenticService.sanitizeAiText(rawLatex1);
      expect(clean1, equals('Rp 2.838.929.510,18 - Rp 867.118.933 = **Rp 1.971.810.577,18**'));

      const rawLatex2 = r'$\text{Rp } 1.971.810.577,18 / 61 \text{ hari } \approx \mathbf{\text{Rp } 32.324.764 \text{ / hari}}$';
      final clean2 = AiAgenticService.sanitizeAiText(rawLatex2);
      expect(clean2, equals('Rp 1.971.810.577,18 / 61 hari ≈ **Rp 32.324.764 / hari**'));

      const rawLatex3 = r'$24 \times \text{Rp } 32.324.764 \approx \mathbf{\text{Rp } 775.794.336}$';
      final clean3 = AiAgenticService.sanitizeAiText(rawLatex3);
      expect(clean3, equals('24 × Rp 32.324.764 ≈ **Rp 775.794.336**'));
    });
  });

  group('Fase 2: Analytic AI - Widget Tests', () {
    testWidgets('3. AiKpiOverviewCards merender 4 kartu KPI utama',
        (tester) async {
      final kpi = AiKpiOverview(
        marginHealthScore: 92,
        activeAnomaliesCount: 1,
        recommendedTbsPriceMin: Decimal.parse('2480'),
        recommendedTbsPriceMax: Decimal.parse('2520'),
        projectedWeeklyProfit: Decimal.parse('42850000'),
        confidenceScore: 0.94,
        totalAnalysedTransactions: 642,
        totalAnalysedShipments: 48,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AiKpiOverviewCards(overview: kpi),
          ),
        ),
      );

      expect(find.text('SKOR KESEHATAN MARGIN'), findsOneWidget);
      expect(find.text('92/100'), findsOneWidget);
      expect(find.text('REKOMENDASI BELI TBS'), findsOneWidget);
      expect(find.text('DETEKSI ANOMALI SORTASI'), findsOneWidget);
      expect(find.text('ESTIMASI LABA MINGGU INI'), findsOneWidget);
    });

    testWidgets('4. AiInsightCard menampilkan aksen dan aksi ekspansi detail',
        (tester) async {
      final insight = AiInsight(
        id: 'test-card',
        title: 'Uji Kartu Anomali',
        summary: 'Ringkasan uji coba kartu anomali',
        detailedExplanation: 'Detail penjelasan mendalam dari AI',
        severity: AiInsightSeverity.critical,
        type: AiInsightType.anomalySortasi,
        metricImpact: 'Dampak: +5% potongan',
        recommendedAction: 'Segera periksa kendaraan',
        timestamp: DateTime.now(),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AiInsightCard(insight: insight),
          ),
        ),
      );

      expect(find.text('Uji Kartu Anomali'), findsOneWidget);
      expect(find.text('Dampak: +5% potongan'), findsOneWidget);
      expect(find.text('Pelajari Detail Analisis'), findsOneWidget);

      // Tap tombol pelajari detail
      await tester.tap(find.text('Pelajari Detail Analisis'));
      await tester.pumpAndSettle();

      expect(find.text('ANALISIS MENDALAM:'), findsOneWidget);
      expect(find.text('Detail penjelasan mendalam dari AI'), findsOneWidget);
    });

    testWidgets('5. AiQuickInsightBanner merender pintasan wawasan di dashboard',
        (tester) async {
      bool opened = false;

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: AiQuickInsightBanner(
                onOpenAiAnalytics: () {
                  opened = true;
                },
              ),
            ),
          ),
        ),
      );

      expect(find.text('ASISTEN ANALITIK AI'), findsOneWidget);
      expect(find.text('Buka Analitik AI'), findsOneWidget);

      await tester.tap(find.text('Buka Analitik AI'));
      await tester.pump();
      expect(opened, isTrue);
    });
  });

  group('AiAgenticService Protocol, Tool Loop & Honesty Tests', () {
    const testConfig = AiEndpointConfig(
      baseUrl: 'https://mock-ai.example.com/v1',
      apiKey: 'test-key',
      modelName: 'test-model',
      isEnabled: true,
    );

    test('6. Mem-parsing content berbentuk List multimodal pada HTTP 200 dan menormalisasi history',
        () async {
      late List<dynamic> capturedMessages;
      http.Client clientFactory() => MockClient((request) async {
            final decoded = jsonDecode(request.body) as Map<String, dynamic>;
            capturedMessages = decoded['messages'] as List<dynamic>;
            return http.Response(
              jsonEncode({
                'choices': [
                  {
                    'finish_reason': 'stop',
                    'message': {
                      'role': 'assistant',
                      'content': [
                        {'type': 'text', 'text': 'Analisis selesai: margin sehat.'},
                      ],
                    },
                  },
                ],
              }),
              200,
              headers: {'content-type': 'application/json'},
            );
          });

      final res = await AiAgenticService.processWithAgenticLlm(
        query: 'Bagaimana kondisi margin saat ini?',
        transaksiList: const [],
        pengirimanList: const [],
        pengeluaranList: const [],
        pabrikList: const [],
        chatHistory: [
          AiChatMessage(
            id: 'ai-greet',
            sender: 'ai',
            text: 'Halo! Saya Asisten AI.',
            timestamp: DateTime(2026, 12, 2),
          ),
        ],
        overrideConfig: testConfig,
        httpClientFactory: clientFactory,
      );

      expect(res.text, equals('Analisis selesai: margin sehat.'));
      // Greeting assistant di awal harus dilewati sehingga urutan role setelah system adalah user
      expect(capturedMessages[0]['role'], equals('system'));
      expect(capturedMessages[1]['role'], equals('user'));
      expect(capturedMessages.length, equals(2));
    });

    test('7. Mengirim field name pada role tool dan pulih lewat sintesis tanpa tools bila langkah berikutnya HTTP 200 kosong',
        () async {
      int callCount = 0;
      late Map<String, dynamic> secondReq;
      late Map<String, dynamic> thirdReq;

      http.Client clientFactory() => MockClient((request) async {
            callCount++;
            final body = jsonDecode(request.body) as Map<String, dynamic>;
            if (callCount == 1) {
              return http.Response(
                jsonEncode({
                  'choices': [
                    {
                      'finish_reason': 'tool_calls',
                      'message': {
                        'role': 'assistant',
                        'content': null,
                        'tool_calls': [
                          {
                            'id': 'call_1',
                            'type': 'function',
                            'function': {
                              'name': 'get_status_saldo_kas',
                              'arguments': '{}',
                            },
                          },
                        ],
                      },
                    },
                  ],
                }),
                200,
              );
            } else if (callCount == 2) {
              secondReq = body;
              // Simulasi provider/proxy mengembalikan HTTP 200 dengan content kosong saat ada role: tool
              return http.Response(
                jsonEncode({
                  'choices': [
                    {
                      'finish_reason': 'stop',
                      'message': {'role': 'assistant', 'content': ''},
                    },
                  ],
                }),
                200,
              );
            } else {
              thirdReq = body;
              // Panggilan sintesis tanpa tools & tanpa role: tool berhasil mengembalikan jawaban
              return http.Response(
                jsonEncode({
                  'choices': [
                    {
                      'finish_reason': 'stop',
                      'message': {
                        'role': 'assistant',
                        'content': 'Sisa saldo kas saat ini adalah Rp 25.000.000.',
                      },
                    },
                  ],
                }),
                200,
              );
            }
          });

      final res = await AiAgenticService.processWithAgenticLlm(
        query: 'Berapa sisa saldo kas?',
        transaksiList: const [],
        pengirimanList: const [],
        pengeluaranList: const [],
        pabrikList: const [],
        toolExecutor: (toolName, args) async => jsonEncode({
          'status': 'success',
          'sisa_saldo_kas_operasional': '25000000',
        }),
        overrideConfig: testConfig,
        httpClientFactory: clientFactory,
      );

      expect(callCount, equals(3));
      expect(res.text, equals('Sisa saldo kas saat ini adalah Rp 25.000.000.'));
      expect(res.text.contains('kode 200'), isFalse);

      // Pastikan panggilan ke-2 menyertakan field `name` di pesan role: tool dan tetap mengirim `tools`
      final secondMsgs = secondReq['messages'] as List<dynamic>;
      final toolMsg = secondMsgs.last as Map<String, dynamic>;
      expect(toolMsg['role'], equals('tool'));
      expect(toolMsg['name'], equals('get_status_saldo_kas'));
      expect(secondReq.containsKey('tools'), isTrue);

      // Pastikan panggilan sintesis ke-3 tidak memakai `tools` dan menyertakan hasil penelusuran
      expect(thirdReq.containsKey('tools'), isFalse);
      final thirdUserMsg = (thirdReq['messages'] as List<dynamic>).last['content'] as String;
      expect(thirdUserMsg.contains('25000000'), isTrue);
    });

    test('8. Menampilkan pesan error provider asli jika JSON HTTP 200 membawa objek error dan jujur soal cakupan sampel',
        () async {
      late String capturedSystemPrompt;
      http.Client clientFactory() => MockClient((request) async {
            final body = jsonDecode(request.body) as Map<String, dynamic>;
            capturedSystemPrompt = (body['messages'] as List<dynamic>)[0]['content'] as String;
            return http.Response(
              jsonEncode({
                'error': {'message': 'Model overloaded, coba lagi nanti'},
              }),
              200,
            );
          });

      final sampleTrx = [
        TransaksiRingkasan(
          id: 't-1',
          kodeTransaksi: 'TRX-001',
          penjualId: 'p-1',
          namaPenjual: 'Pak Andi',
          tanggalTransaksi: DateTime(2026, 12, 1),
          totalBeratKotorKg: Decimal.parse('1000'),
          totalBeratBersihKg: Decimal.parse('950'),
          totalPotonganRp: Decimal.parse('100000'),
          totalNilai: Decimal.parse('2375000'),
          status: 'selesai',
          createdAt: DateTime(2026, 12, 1),
        ),
      ];

      final res = await AiAgenticService.processWithAgenticLlm(
        query: 'Berapa total pembelian hari ini?',
        transaksiList: sampleTrx,
        pengirimanList: const [],
        pengeluaranList: const [],
        pabrikList: const [],
        totalTransaksiCount: 250,
        referenceNow: DateTime(2026, 12, 2),
        overrideConfig: testConfig,
        httpClientFactory: clientFactory,
      );

      expect(capturedSystemPrompt.contains('1 transaksi terbaru dari total 250 transaksi di database'), isTrue);
      expect(capturedSystemPrompt.contains('Waktu Referensi Sistem: 2026-12-02'), isTrue);
      expect(res.text.contains('Model overloaded, coba lagi nanti'), isTrue);
    });
  });
}
