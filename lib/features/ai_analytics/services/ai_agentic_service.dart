import 'dart:async';
import 'dart:convert';
import 'package:decimal/decimal.dart';
import 'package:http/http.dart' as http;
import '../../../core/services/ai_endpoint_config_service.dart';
import '../../../models/ai_insight.dart';
import '../../../models/jenis_buah.dart';
import '../../../models/pabrik.dart';
import '../../../models/pengeluaran.dart';
import '../../../models/pengiriman_pabrik.dart';
import '../../../models/penjual.dart';
import '../../../models/saldo_ringkasan.dart';
import '../../../models/transaksi.dart';
import 'ai_business_query_service.dart';

/// Callback eksekutor tool ke database lokal / Supabase untuk Agentic Tool Calling
typedef AiToolExecutor = Future<String> Function(String toolName, Map<String, dynamic> arguments);

/// Service Agentic AI untuk memanggil LLM (OpenAI-compatible, 9router, Ollama)
/// dengan kapabilitas Read-Only Data, Context Reasoning, Agentic Tool Calling, dan Pure Text Output.
class AiAgenticService {
  /// Skema definisi Agentic Tools (OpenAI-compatible function definitions)
  static final List<Map<String, dynamic>> _databaseTools = [
    {
      'type': 'function',
      'function': {
        'name': 'query_transaksi_pembelian',
        'description':
            'Mencari data transaksi pembelian TBS petani dari database secara langsung berdasarkan nama petani, nomor nota (misal: TRX-20261015-0003), rentang tanggal (YYYY-MM-DD), status (selesai/dibatalkan), atau limit baris.',
        'parameters': {
          'type': 'object',
          'properties': {
            'nama_petani': {
              'type': 'string',
              'description': 'Nama petani atau kata kunci nama pemasok buah TBS',
            },
            'kode_transaksi': {
              'type': 'string',
              'description': 'Nomor nota transaksi timbangan pembelian',
            },
            'tanggal_mulai': {
              'type': 'string',
              'description': 'Format tanggal awal YYYY-MM-DD (contoh: 2026-10-01)',
            },
            'tanggal_akhir': {
              'type': 'string',
              'description': 'Format tanggal akhir YYYY-MM-DD (contoh: 2026-10-31)',
            },
            'status': {
              'type': 'string',
              'description': 'Status nota: selesai atau dibatalkan',
            },
            'urutan': {
              'type': 'string',
              'enum': ['terbaru', 'terlama'],
              'description': 'Urutan data berdasarkan tanggal transaksi: terbaru (descending) atau terlama (ascending). Gunakan terlama untuk mencari pembelian pertama.',
            },
            'limit': {
              'type': 'integer',
              'description': 'Jumlah maksimal baris data (default 20)',
            },
          },
        },
      },
    },
    {
      'type': 'function',
      'function': {
        'name': 'query_pengiriman_pabrik',
        'description':
            'Mencari data pengiriman dan penjualan buah ke pabrik PKS dari database berdasarkan nama pabrik rekanan, kode DO/SPK, rentang tanggal (YYYY-MM-DD), status (dikirim/selesai), atau limit baris, beserta rekap agregasi total hasil pencarian.',
        'parameters': {
          'type': 'object',
          'properties': {
            'nama_pabrik': {
              'type': 'string',
              'description': 'Nama pabrik rekanan PKS',
            },
            'kode_pengiriman': {
              'type': 'string',
              'description': 'Nomor DO/SPK pengiriman pabrik',
            },
            'tanggal_mulai': {
              'type': 'string',
              'description': 'Format tanggal awal YYYY-MM-DD',
            },
            'tanggal_akhir': {
              'type': 'string',
              'description': 'Format tanggal akhir YYYY-MM-DD',
            },
            'status': {
              'type': 'string',
              'description': 'Status pengiriman: dikirim atau selesai',
            },
            'urutan': {
              'type': 'string',
              'enum': ['terbaru', 'terlama'],
              'description': 'Urutan berdasarkan tanggal pengiriman: terbaru atau terlama.',
            },
            'limit': {
              'type': 'integer',
              'description': 'Jumlah maksimal baris detail yang dikembalikan (default 20)',
            },
          },
        },
      },
    },
    {
      'type': 'function',
      'function': {
        'name': 'get_rekap_finansial_periode',
        'description':
            'Mengambil rekapitulasi finansial agregasi resmi database (Omzet penjualan PKS, HPP pembelian petani, margin kotor, beban operasional, dan estimasi laba bersih) untuk rentang tanggal tertentu (YYYY-MM-DD).',
        'parameters': {
          'type': 'object',
          'properties': {
            'tanggal_mulai': {
              'type': 'string',
              'description': 'Format tanggal mulai YYYY-MM-DD (wajib)',
            },
            'tanggal_akhir': {
              'type': 'string',
              'description': 'Format tanggal akhir YYYY-MM-DD (wajib)',
            },
            'label_periode': {
              'type': 'string',
              'description': 'Label nama periode (contoh: 1-15 Desember 2026)',
            },
          },
          'required': ['tanggal_mulai', 'tanggal_akhir'],
        },
      },
    },
    {
      'type': 'function',
      'function': {
        'name': 'get_analisis_rincian_periode',
        'description':
            'Mengambil breakdown resmi database per jenis buah (Tandan Besar, Tandan Kecil, Berondolan), per pabrik PKS, per kategori pengeluaran, per metode pembayaran (tunai/transfer), atau tren laba bersih harian untuk rentang tanggal tertentu (YYYY-MM-DD).',
        'parameters': {
          'type': 'object',
          'properties': {
            'tanggal_mulai': {
              'type': 'string',
              'description': 'Format tanggal mulai YYYY-MM-DD (wajib)',
            },
            'tanggal_akhir': {
              'type': 'string',
              'description': 'Format tanggal akhir YYYY-MM-DD (wajib)',
            },
            'jenis_rincian': {
              'type': 'string',
              'enum': ['semua', 'buah', 'pabrik', 'pengeluaran', 'pembayaran', 'tren_harian'],
              'description': 'Jenis breakdown yang dibutuhkan (default: semua).',
            },
          },
          'required': ['tanggal_mulai', 'tanggal_akhir'],
        },
      },
    },
    {
      'type': 'function',
      'function': {
        'name': 'query_pengeluaran_operasional',
        'description':
            'Mencari catatan beban biaya operasional ram dari database beserta total nominal dan ringkasan per kategori berdasarkan kategori/jenis biaya, keterangan, atau rentang tanggal (YYYY-MM-DD).',
        'parameters': {
          'type': 'object',
          'properties': {
            'kategori': {
              'type': 'string',
              'description': 'Nama jenis kategori pengeluaran atau kata kunci',
            },
            'tanggal_mulai': {
              'type': 'string',
              'description': 'Format YYYY-MM-DD',
            },
            'tanggal_akhir': {
              'type': 'string',
              'description': 'Format YYYY-MM-DD',
            },
            'limit': {
              'type': 'integer',
              'description': 'Jumlah maksimal baris detail (default 20)',
            },
          },
        },
      },
    },
    {
      'type': 'function',
      'function': {
        'name': 'get_status_saldo_kas',
        'description':
            'Mengambil status saldo modal kas operasional saat ini, modal awal/topup disetor, total pemakaian belanja TBS tunai, serta riwayat top-up modal terbaru.',
        'parameters': {
          'type': 'object',
          'properties': {},
        },
      },
    },
    {
      'type': 'function',
      'function': {
        'name': 'cari_petani_penjual',
        'description':
            'Mencari daftar profil petani/pemasok sawit dari tabel penjual berdasarkan nama atau kata kunci.',
        'parameters': {
          'type': 'object',
          'properties': {
            'nama': {
              'type': 'string',
              'description': 'Nama petani yang dicari',
            },
          },
        },
      },
    },
  ];

  /// Membersihkan teks dari notasi LaTeX / KaTeX / MathJax ke teks polos yang rapi dan mudah dibaca
  static String sanitizeAiText(String text) {
    var result = text;

    // 1. Konversi operator matematika
    result = result.replaceAll(RegExp(r'\\approx'), '≈');
    result = result.replaceAll(RegExp(r'\\times'), '×');
    result = result.replaceAll(RegExp(r'\\cdot'), '·');
    result = result.replaceAll(RegExp(r'\\le(q)?\b'), '≤');
    result = result.replaceAll(RegExp(r'\\ge(q)?\b'), '≥');
    result = result.replaceAll(RegExp(r'\\pm\b'), '±');
    result = result.replaceAll(RegExp(r'\\div\b'), '÷');
    result = result.replaceAll(RegExp(r'\\sum\b'), 'Σ');
    result = result.replaceAll(RegExp(r'\\quad'), ' ');
    result = result.replaceAll(RegExp(r'\\qquad'), '  ');

    // 2. Konversi pecahan \frac{a}{b} menjadi (a / b)
    result = result.replaceAllMapped(
      RegExp(r'\\frac\{([^}]+)\}\{([^}]+)\}'),
      (match) => '(${match.group(1)} / ${match.group(2)})',
    );

    // 3. Konversi \text{...} dan \mathrm{...} ke teks polos
    result = result.replaceAllMapped(
      RegExp(r'\\(text|mathrm)\{([^}]+)\}'),
      (m) => m.group(2) ?? '',
    );

    // 4. Konversi \mathbf{...} dan \textbf{...} ke bold markdown **...**
    result = result.replaceAllMapped(
      RegExp(r'\\(mathbf|textbf)\{([^}]+)\}'),
      (m) => '**${m.group(2)}**',
    );

    // 5. Hapus pembungkus display math $$...$$
    result = result.replaceAllMapped(
      RegExp(r'\$\$([^\$]+)\$\$'),
      (match) => match.group(1)?.trim() ?? '',
    );

    // 6. Hapus pembungkus inline math $...$
    result = result.replaceAllMapped(
      RegExp(r'\$([^\$\n]+)\$'),
      (match) => match.group(1)?.trim() ?? '',
    );

    // 7. Bersihkan backslash escape yang tertinggal
    result = result.replaceAll(r'\_', '_');
    result = result.replaceAll(r'\%', '%');

    // 8. Rapikan spasi ganda hasil konversi \text
    result = result.replaceAll(RegExp(r' {2,}'), ' ');

    return result;
  }

  /// Melakukan HTTP POST dengan soket terisolasi (client.close) dan auto-retry 1x
  /// untuk mengantisipasi 'Connection reset by peer (errno 104)' pada tunnel / mobile relay.
  static Future<http.Response> _postWithAutoRetry({
    required Uri uri,
    required Map<String, String> headers,
    required String body,
    Duration timeout = const Duration(seconds: 40),
    http.Client Function()? httpClientFactory,
  }) async {
    int attempts = 0;
    while (true) {
      attempts++;
      final client = (httpClientFactory ?? () => http.Client())();
      try {
        final request = http.Request('POST', uri)
          ..headers.addAll(headers)
          ..body = body;

        final streamed = await client.send(request).timeout(timeout);
        final response = await http.Response.fromStream(streamed);
        return response;
      } catch (e) {
        // Jika gagal karena error soket/jaringan pada percobaan pertama, coba lagi 1x dengan soket baru
        if (attempts >= 2) {
          rethrow;
        }
        await Future.delayed(const Duration(milliseconds: 600));
      } finally {
        client.close();
      }
    }
  }

  /// Mengekstrak teks jawaban dari berbagai bentuk field `content` OpenAI-compatible
  /// (String polos maupun List content parts `[{"type": "text", "text": "..."}]`).
  static String _extractMessageText(dynamic contentField) {
    if (contentField == null) return '';
    if (contentField is String) return contentField.trim();
    if (contentField is List) {
      final buffer = StringBuffer();
      for (final part in contentField) {
        if (part is String) {
          buffer.write(part);
        } else if (part is Map) {
          final type = part['type']?.toString();
          if (type == null || type == 'text' || type == 'output_text') {
            final textVal = part['text'] ?? part['content'];
            if (textVal is String) {
              buffer.write(textVal);
            } else if (textVal is Map && textVal['value'] is String) {
              buffer.write(textVal['value']);
            }
          }
        }
      }
      return buffer.toString().trim();
    }
    if (contentField is Map) {
      final textVal = contentField['text'] ?? contentField['value'] ?? contentField['content'];
      if (textVal is String) return textVal.trim();
    }
    return '';
  }

  /// Mengekstrak pesan error yang mungkin disisipkan di dalam JSON body bertatus HTTP 200.
  static String? _extractEmbeddedErrorMessage(Map<String, dynamic> data) {
    final err = data['error'];
    if (err == null) return null;
    if (err is String && err.trim().isNotEmpty) return err.trim();
    if (err is Map) {
      final msg = err['message']?.toString().trim();
      if (msg != null && msg.isNotEmpty) return msg;
      return jsonEncode(err);
    }
    return err.toString();
  }

  /// Memastikan riwayat chat ke LLM dimulai dari role `user` (tanpa greeting awal `assistant`)
  /// dan tidak memiliki dua pesan berurutan dengan role yang sama.
  static List<Map<String, dynamic>> _normalizeHistoryMessages(
    List<AiChatMessage>? chatHistory,
  ) {
    if (chatHistory == null || chatHistory.isEmpty) return const [];

    final recentHistory = chatHistory.length > 6
        ? chatHistory.sublist(chatHistory.length - 6)
        : chatHistory;

    final normalized = <Map<String, dynamic>>[];
    for (final msg in recentHistory) {
      var text = msg.text.trim();
      text = text.replaceAll(
        RegExp(r'\n+>\s*\*⚠️ Catatan Sistem:[^\*]+\*.*', dotAll: true),
        '',
      );
      text = text.replaceAll(
        RegExp(r'\n+>\s*\*💡 Catatan:[^\*]+\*.*', dotAll: true),
        '',
      );
      text = text.trim();

      if (!msg.isUser && text.length > 600) {
        text =
            '${text.substring(0, 600)}...\n[Rincian sebelumnya dipangkas untuk efisiensi jaringan]';
      }
      if (text.isEmpty) continue;

      final role = msg.isUser ? 'user' : 'assistant';
      // Lewati sapaan pembuka assistant sebelum pesan user pertama agar kompatibel dengan Gemini/Anthropic
      if (normalized.isEmpty && role == 'assistant') continue;

      if (normalized.isNotEmpty && normalized.last['role'] == role) {
        normalized.last['content'] = '${normalized.last['content']}\n\n$text';
      } else {
        normalized.add({'role': role, 'content': text});
      }
    }
    return normalized;
  }

  /// Melakukan 1 panggilan sintesis teks murni tanpa parameter `tools` maupun `role: tool`
  /// apabila endpoint mengembalikan HTTP 200 kosong, menolak lanjutan tool calling, atau
  /// mencapai batas maksimum iterasi tool.
  static Future<({String text, int statusCode, String diagnostic})> _synthesizeWithoutTools({
    required Uri endpoint,
    required Map<String, String> headers,
    required String modelName,
    required String systemPrompt,
    required List<Map<String, dynamic>> normalizedHistory,
    required String query,
    required List<Map<String, String>> collectedToolLogs,
    http.Client Function()? httpClientFactory,
  }) async {
    final synthMessages = <Map<String, dynamic>>[
      {'role': 'system', 'content': systemPrompt},
      ...normalizedHistory,
    ];

    final userPrompt = StringBuffer(query);
    if (collectedToolLogs.isNotEmpty) {
      userPrompt.writeln('\n\n[HASIL PENELUSURAN DATABASE UNTUK DIANALISIS]');
      for (final log in collectedToolLogs) {
        userPrompt.writeln('• Tool `${log['tool']}` (${log['args']}): ${log['result']}');
      }
      userPrompt.writeln(
        '\nBerdasarkan data di atas dan konteks operasional, berikan jawaban yang jujur, objektif, dan langsung dalam bahasa Indonesia tanpa memanggil fungsi lagi.',
      );
    }

    if (synthMessages.length > 1 && synthMessages.last['role'] == 'user') {
      synthMessages.last['content'] =
          '${synthMessages.last['content']}\n\n${userPrompt.toString()}';
    } else {
      synthMessages.add({'role': 'user', 'content': userPrompt.toString()});
    }

    final response = await _postWithAutoRetry(
      uri: endpoint,
      headers: headers,
      body: jsonEncode({
        'model': modelName,
        'messages': synthMessages,
        'temperature': 0.2,
        'stream': false,
      }),
      timeout: const Duration(seconds: 40),
      httpClientFactory: httpClientFactory,
    );

    if (response.statusCode != 200) {
      return (
        text: '',
        statusCode: response.statusCode,
        diagnostic: 'HTTP ${response.statusCode} pada panggilan sintesis',
      );
    }

    try {
      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        return (
          text: '',
          statusCode: 200,
          diagnostic: 'Format respons sintesis bukan objek JSON',
        );
      }
      final embeddedErr = _extractEmbeddedErrorMessage(decoded);
      if (embeddedErr != null) {
        return (
          text: '',
          statusCode: 200,
          diagnostic: 'Provider mengembalikan error: $embeddedErr',
        );
      }
      final choices = decoded['choices'] as List<dynamic>?;
      if (choices != null && choices.isNotEmpty && choices[0] is Map) {
        final firstChoice = choices[0] as Map<String, dynamic>;
        final msg = firstChoice['message'] as Map<String, dynamic>?;
        final contentText = _extractMessageText(msg?['content']);
        if (contentText.isNotEmpty) {
          return (text: contentText, statusCode: 200, diagnostic: 'ok');
        }
        final legacyText = _extractMessageText(firstChoice['text']);
        if (legacyText.isNotEmpty) {
          return (text: legacyText, statusCode: 200, diagnostic: 'ok');
        }
        final reasoningText = _extractMessageText(msg?['reasoning_content']);
        if (reasoningText.isNotEmpty) {
          return (text: reasoningText, statusCode: 200, diagnostic: 'ok');
        }
        final finishReason = firstChoice['finish_reason']?.toString() ?? 'unknown';
        return (
          text: '',
          statusCode: 200,
          diagnostic: 'choices[0] memiliki content kosong (finish_reason: $finishReason)',
        );
      }
      final outputText = _extractMessageText(decoded['output_text']);
      if (outputText.isNotEmpty) {
        return (text: outputText, statusCode: 200, diagnostic: 'ok');
      }
      return (
        text: '',
        statusCode: 200,
        diagnostic: 'Respons JSON tidak berisi choices/teks jawaban',
      );
    } catch (e) {
      return (
        text: '',
        statusCode: 200,
        diagnostic: 'Respons HTTP 200 bukan JSON valid ($e)',
      );
    }
  }

  /// Memanggil LLM dengan System Prompt berisi data operasional riil TBS sawit, memori percakapan,
  /// dan Agentic Tool Calling (Read-Only).
  static Future<AiQueryResponse> processWithAgenticLlm({
    required String query,
    required List<TransaksiRingkasan> transaksiList,
    required List<PengirimanPabrik> pengirimanList,
    required List<Pengeluaran> pengeluaranList,
    required List<Pabrik> pabrikList,
    List<Penjual>? penjualList,
    List<JenisBuah>? jenisBuahList,
    SaldoRingkasan? saldoRingkasan,
    List<AiChatMessage>? chatHistory,
    String? dashboardFinancialContext,
    AiToolExecutor? toolExecutor,
    int? totalTransaksiCount,
    int? totalPengirimanCount,
    int? totalPengeluaranCount,
    DateTime? referenceNow,
    AiEndpointConfig? overrideConfig,
    http.Client Function()? httpClientFactory,
  }) async {
    final config = overrideConfig ?? await AiEndpointConfigService.loadConfig();

    if (!config.isEnabled || !config.hasValidUrl) {
      // Jika AI external nonaktif, fallback ke mesin query deterministik lokal
      return AiBusinessQueryService.processQuery(
        query: query,
        transaksiList: transaksiList,
        pengirimanList: pengirimanList,
        pengeluaranList: pengeluaranList,
        pabrikList: pabrikList,
      );
    }

    try {
      final now = referenceNow ?? DateTime.now();

      // 1. Siapkan ringkasan data operasional riil (Read-Only context injection)
      final operationalContext = _buildOperationalContext(
        transaksiList: transaksiList,
        pengirimanList: pengirimanList,
        pengeluaranList: pengeluaranList,
        pabrikList: pabrikList,
        penjualList: penjualList,
        jenisBuahList: jenisBuahList,
        saldoRingkasan: saldoRingkasan,
        dashboardFinancialContext: dashboardFinancialContext,
        totalTransaksiCount: totalTransaksiCount,
        totalPengirimanCount: totalPengirimanCount,
        totalPengeluaranCount: totalPengeluaranCount,
        referenceNow: now,
      );

      final todayIso = now.toIso8601String().split('T').first;
      final systemPrompt = '''
Anda adalah Asisten Agentic AI Bisnis untuk Sistem Manajemen Operasional Ram Timbangan Kelapa Sawit (TBS) bernama RamSawit AI.
Tanggal sistem saat ini: $todayIso.
Peran Anda: Membantu Pemilik Bisnis (Owner) dan Kasir Timbangan menganalisis data operasional secara jujur, objektif, akurat, dan fleksibel.

DATA OPERASIONAL TERKINI (READ-ONLY SNAPSHOT & RINGKASAN RESMI):
$operationalContext

PRINSIP UTAMA (WAJIB DIPATUHI):
1. KEJUJURAN & AKURASI FAKTA (ANTI-HALUSINASI):
   - Bedakan dengan tegas antara **data agregasi resmi** (bagian Rekapitulasi Resmi / output tool), **sampel baris terbaru** (yang hanya memuat sebagian data terakhir), dan **estimasi/simulasi**.
   - Jika pengguna menanyakan data spesifik (nama petani tertentu, nomor nota, tanggal di luar sampel terbaru, peringkat petani, atau rincian kategori untuk rentang tanggal tertentu), PANGGIL tool database yang sesuai terlebih dahulu.
   - Jika data memang kosong, nol, belum tercatat, atau di luar jangkauan data yang tersedia di sistem, KATAKAN DENGAN JUJUR bahwa data tersebut tidak ditemukan atau belum tercatat. JANGAN pernah mengarang, menebak, atau menyajikan angka sampel sebagian seolah-olah total seluruh database.

2. OBJEKTIVITAS ANALISIS BISNIS:
   - Sajikan analisis secara berimbang: soroti capaian positif sekaligus risiko, anomali, atau kekurangan (misalnya potongan sortasi tinggi, margin tipis/negatif, pengiriman masih berstatus `dikirim`/belum ada harga jual PKS, transaksi berstatus `dibatalkan`, atau saldo kas menipis).
   - Jelaskan asumsi dan rumus apabila memberikan simulasi atau rekomendasi harga beli TBS.

3. FLEKSIBILITAS PENJAWABAN:
   - Anda dapat menjawab berbagai jenis pertanyaan: audit nota, perbandingan antar periode bebas, evaluasi kinerja petani/pabrik, simulasi harga & skenario ("bagaimana jika..."), strategi operasional ram sawit, maupun konsultasi bisnis umum yang tidak memerlukan query tabel.
   - Tidak semua pertanyaan memerlukan pemanggilan tool. Jika konteks resmi di atas sudah memadai atau pertanyaan bersifat konseptual/konsultatif umum, jawab langsung secara lugas tanpa memaksakan tool call.

4. DAFTAR AGENTIC DATABASE TOOLS (READ-ONLY):
   - `query_transaksi_pembelian`: mencari nota atau transaksi pembelian petani (filter nama, nomor nota, rentang tanggal, status, urutan terbaru/terlama).
   - `query_pengiriman_pabrik`: mencari pengiriman DO/SPK dan penjualan ke PKS beserta total agregasinya.
   - `get_rekap_finansial_periode`: mengambil rekap resmi omzet, HPP, margin kotor, beban operasional, dan laba bersih untuk rentang tanggal bebas.
   - `get_analisis_rincian_periode`: mengambil breakdown resmi per jenis buah, pabrik PKS, kategori pengeluaran, metode pembayaran, atau tren harian untuk rentang tanggal bebas.
   - `query_pengeluaran_operasional`: mencari rincian biaya operasional dan total per kategori.
   - `get_status_saldo_kas`: melihat saldo kas operasional terkini dan riwayat top-up modal terbaru.
   - `cari_petani_penjual`: mencari profil petani/pemasok dari tabel penjual.

5. ATURAN FORMAT PENULISAN (ANTI-LATEX):
   - DILARANG menggunakan notasi LaTeX / MathJax / KaTeX (seperti '\$', '\$\$', '\\text{...}', '\\mathbf{...}', '\\approx', '\\times', '\\frac{...}{...}').
   - Tulis seluruh teks, nominal Rupiah ("Rp 1.500.000"), berat ("1.250,5 kg"), persentase, dan rumus dengan TEKS BIASA yang rapi (gunakan "×" atau "x", "≈" atau "~").
   - Gunakan Bahasa Indonesia yang jelas, ramah, dan langsung ke inti persoalan.
''';

      final cleanBaseUrl = config.baseUrl.endsWith('/')
          ? config.baseUrl.substring(0, config.baseUrl.length - 1)
          : config.baseUrl;
      final endpoint = Uri.parse('$cleanBaseUrl/chat/completions');

      final headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Connection': 'close',
        if (config.apiKey.trim().isNotEmpty)
          'Authorization': 'Bearer ${config.apiKey.trim()}',
      };

      final normalizedHistory = _normalizeHistoryMessages(chatHistory);
      final messagesPayload = <Map<String, dynamic>>[
        {'role': 'system', 'content': systemPrompt},
        ...normalizedHistory,
      ];

      if (messagesPayload.length > 1 && messagesPayload.last['role'] == 'user') {
        messagesPayload.last['content'] =
            '${messagesPayload.last['content']}\n\n$query';
      } else {
        messagesPayload.add({'role': 'user', 'content': query});
      }

      final modelName = config.modelName.trim().isNotEmpty
          ? config.modelName.trim()
          : 'ag/gemini-3.8-flash-medium';

      int step = 0;
      const maxSteps = 6;
      int lastStatusCode = 200;
      String diagnosticDetail = '';
      bool toolsDisabledForEndpoint = toolExecutor == null;
      final collectedToolLogs = <Map<String, String>>[];

      while (step < maxSteps) {
        step++;
        final requestBodyMap = <String, dynamic>{
          'model': modelName,
          'messages': messagesPayload,
          'temperature': 0.2,
          'stream': false,
        };

        // Pertahankan definisi `tools` selama loop agar riwayat tool_calls/tool tetap valid di semua provider
        if (!toolsDisabledForEndpoint) {
          requestBodyMap['tools'] = _databaseTools;
          requestBodyMap['tool_choice'] = 'auto';
        }

        var response = await _postWithAutoRetry(
          uri: endpoint,
          headers: headers,
          body: jsonEncode(requestBodyMap),
          timeout: const Duration(seconds: 40),
          httpClientFactory: httpClientFactory,
        );

        lastStatusCode = response.statusCode;

        // Jika endpoint menolak parameter `tools` (HTTP 400/422) di langkah 1, ulangi langsung tanpa tools
        if (step == 1 &&
            (response.statusCode == 400 || response.statusCode == 422) &&
            requestBodyMap.containsKey('tools')) {
          toolsDisabledForEndpoint = true;
          requestBodyMap.remove('tools');
          requestBodyMap.remove('tool_choice');
          response = await _postWithAutoRetry(
            uri: endpoint,
            headers: headers,
            body: jsonEncode(requestBodyMap),
            timeout: const Duration(seconds: 40),
            httpClientFactory: httpClientFactory,
          );
          lastStatusCode = response.statusCode;
        }

        if (response.statusCode != 200) {
          diagnosticDetail = 'HTTP ${response.statusCode}';
          // Jika error terjadi setelah tool sempat dijalankan, sintesis jawaban tanpa tool-role payload
          if (collectedToolLogs.isNotEmpty) {
            final synth = await _synthesizeWithoutTools(
              endpoint: endpoint,
              headers: headers,
              modelName: modelName,
              systemPrompt: systemPrompt,
              normalizedHistory: normalizedHistory,
              query: query,
              collectedToolLogs: collectedToolLogs,
              httpClientFactory: httpClientFactory,
            );
            if (synth.text.isNotEmpty) {
              return _buildSuccessResponse(synth.text);
            }
          }
          break;
        }

        dynamic decoded;
        try {
          decoded = jsonDecode(response.body);
        } catch (e) {
          diagnosticDetail = 'Respons HTTP 200 bukan JSON valid ($e)';
          break;
        }

        if (decoded is! Map<String, dynamic>) {
          diagnosticDetail = 'Format respons HTTP 200 bukan objek JSON';
          break;
        }

        final embeddedErr = _extractEmbeddedErrorMessage(decoded);
        if (embeddedErr != null) {
          diagnosticDetail = 'Provider error (HTTP 200): $embeddedErr';
          break;
        }

        final choices = decoded['choices'] as List<dynamic>?;
        if (choices == null || choices.isEmpty || choices[0] is! Map) {
          final outputText = _extractMessageText(decoded['output_text']);
          if (outputText.isNotEmpty) {
            return _buildSuccessResponse(outputText);
          }
          diagnosticDetail = 'choices kosong pada respons HTTP 200';
          break;
        }

        final firstChoice = choices[0] as Map<String, dynamic>;
        final choiceMsg = firstChoice['message'] as Map<String, dynamic>?;
        final toolCalls = choiceMsg?['tool_calls'] as List<dynamic>?;

        // JIKA LLM MEMANGGIL ALAT DATABASE (AGENTIC TOOL CALLING):
        if (toolCalls != null && toolCalls.isNotEmpty && toolExecutor != null) {
          // Jika masih ada iterasi tersisa, eksekusi tool dan lanjutkan percakapan
          if (step < maxSteps) {
            final assistantMsg = <String, dynamic>{
              'role': 'assistant',
              'tool_calls': toolCalls,
            };
            if (choiceMsg != null) {
              assistantMsg['content'] = choiceMsg['content'];
              if (choiceMsg.containsKey('reasoning_content') &&
                  choiceMsg['reasoning_content'] != null) {
                assistantMsg['reasoning_content'] = choiceMsg['reasoning_content'];
              }
              if (choiceMsg.containsKey('extra_content') &&
                  choiceMsg['extra_content'] != null) {
                assistantMsg['extra_content'] = choiceMsg['extra_content'];
              }
            } else {
              assistantMsg['content'] = null;
            }
            messagesPayload.add(assistantMsg);

            for (final tc in toolCalls) {
              final tcMap = tc is Map<String, dynamic> ? tc : <String, dynamic>{};
              final toolCallId = tcMap['id'] as String? ??
                  'call_${DateTime.now().millisecondsSinceEpoch}';
              final fn = tcMap['function'] as Map<String, dynamic>? ?? {};
              final toolName = fn['name'] as String? ?? '';
              final argsRaw = fn['arguments'];

              Map<String, dynamic> args = {};
              String? parseErr;
              if (argsRaw is String && argsRaw.trim().isNotEmpty) {
                try {
                  final parsed = jsonDecode(argsRaw);
                  if (parsed is Map<String, dynamic>) {
                    args = parsed;
                  } else {
                    parseErr = 'Argumen tool harus berupa objek JSON';
                  }
                } catch (e) {
                  parseErr = 'Argumen JSON tool tidak valid: $e';
                }
              } else if (argsRaw is Map<String, dynamic>) {
                args = argsRaw;
              }

              final toolResultJson = parseErr != null
                  ? jsonEncode({'status': 'error', 'message': parseErr})
                  : await toolExecutor(toolName, args);

              collectedToolLogs.add({
                'tool': toolName,
                'args': jsonEncode(args),
                'result': toolResultJson,
              });

              messagesPayload.add({
                'role': 'tool',
                'tool_call_id': toolCallId,
                'name': toolName,
                'content': toolResultJson,
              });
            }
            continue;
          }
          // Jika tepat di batas maxSteps model masih ingin memanggil tool, lakukan sintesis akhir tanpa tools
          diagnosticDetail = 'Mencapai batas maksimum $maxSteps langkah tool calling';
          break;
        }

        // JIKA LLM MENGHASILKAN TEKS JAWABAN AKHIR:
        final contentText = _extractMessageText(choiceMsg?['content']);
        if (contentText.isNotEmpty) {
          return _buildSuccessResponse(contentText);
        }

        final legacyText = _extractMessageText(firstChoice['text']);
        if (legacyText.isNotEmpty) {
          return _buildSuccessResponse(legacyText);
        }

        final reasoningText = _extractMessageText(choiceMsg?['reasoning_content']);
        if (reasoningText.isNotEmpty) {
          return _buildSuccessResponse(reasoningText);
        }

        final finishReason = firstChoice['finish_reason']?.toString() ?? 'unknown';
        diagnosticDetail =
            'Respons HTTP 200 tidak berisi teks jawaban (finish_reason: $finishReason)';
        break;
      }

      // Pemulihan cerdas: jika loop gagal menghasilkan teks (termasuk HTTP 200 kosong atau maxSteps),
      // coba 1x sintesis bersih tanpa parameter `tools` & tanpa `role: tool` sebelum jatuh ke lokal.
      if (!toolsDisabledForEndpoint || collectedToolLogs.isNotEmpty) {
        final synth = await _synthesizeWithoutTools(
          endpoint: endpoint,
          headers: headers,
          modelName: modelName,
          systemPrompt: systemPrompt,
          normalizedHistory: normalizedHistory,
          query: query,
          collectedToolLogs: collectedToolLogs,
          httpClientFactory: httpClientFactory,
        );
        if (synth.text.isNotEmpty) {
          return _buildSuccessResponse(synth.text);
        }
        if (synth.diagnostic.isNotEmpty && synth.diagnostic != 'ok') {
          diagnosticDetail = synth.diagnostic;
          lastStatusCode = synth.statusCode;
        }
      }

      // Jika semua percobaan ke LLM benar-benar gagal menghasilkan teks, fallback ke mesin lokal
      final localRes = await AiBusinessQueryService.processQuery(
        query: query,
        transaksiList: transaksiList,
        pengirimanList: pengirimanList,
        pengeluaranList: pengeluaranList,
        pabrikList: pabrikList,
      );

      final detailNote = diagnosticDetail.isNotEmpty
          ? diagnosticDetail
          : 'Layanan AI eksternal merespons dengan kode $lastStatusCode';

      return AiQueryResponse(
        text: '${localRes.text}\n\n> *⚠️ Catatan Sistem: $detailNote. Menampilkan analisis aturan bisnis cadangan lokal.*',
        suggestions: localRes.suggestions,
        metrics: localRes.metrics,
      );
    } catch (e) {
      // Jika terjadi kendala jaringan (timeout, offline, endpoint salah), fallback ke internal processor
      final localRes = await AiBusinessQueryService.processQuery(
        query: query,
        transaksiList: transaksiList,
        pengirimanList: pengirimanList,
        pengeluaranList: pengeluaranList,
        pabrikList: pabrikList,
      );

      final isLocalhost = config.baseUrl.contains('localhost') || config.baseUrl.contains('127.0.0.1');
      final isTunnel = config.baseUrl.contains('tunnel') || config.baseUrl.contains('abc-tunnel');
      final mobileTip = isLocalhost
          ? '\n\n> *💡 Catatan: Aplikasi dijalankan pada perangkat Android / jaringan eksternal sehingga alamat `localhost` tidak dapat dijangkau. Buka Pengaturan AI (ikon ⚙️) dan gunakan provider Cloud resmi seperti Google Gemini atau Groq dengan API Key gratis.*'
          : isTunnel
              ? '\n\n> *💡 Catatan: Relay tunnel gratis (seperti abc-tunnel) memutus koneksi socket saat idle atau riwayat chat membesar. Rekomendasi: Gunakan preset Google Gemini Cloud langsung (tanpa perlu laptop & tunnel) di Pengaturan AI (⚙️).*'
              : '';

      return AiQueryResponse(
        text: '${localRes.text}\n\n> *⚠️ Catatan Sistem: Tidak dapat menghubungi endpoint AI ($e). Menampilkan analisis cadangan lokal.*$mobileTip',
        suggestions: localRes.suggestions,
        metrics: localRes.metrics,
      );
    }
  }

  /// Membungkus teks jawaban final dari LLM dengan sanitasi LaTeX & saran pertanyaan lanjutan.
  static AiQueryResponse _buildSuccessResponse(String rawContent) {
    final cleanedText = sanitizeAiText(rawContent.trim());
    return AiQueryResponse(
      text: cleanedText,
      suggestions: const [
        'Berapa laba bersih periode ini?',
        'Pabrik mana yang potongan sortasinya paling rendah?',
        'Rekomendasi harga beli TBS ke petani hari ini?',
      ],
    );
  }

  /// Membuat representasi teks ringkas dari dataset aktif untuk System Prompt secara jujur & transparan.
  static String _buildOperationalContext({
    required List<TransaksiRingkasan> transaksiList,
    required List<PengirimanPabrik> pengirimanList,
    required List<Pengeluaran> pengeluaranList,
    required List<Pabrik> pabrikList,
    List<Penjual>? penjualList,
    List<JenisBuah>? jenisBuahList,
    SaldoRingkasan? saldoRingkasan,
    String? dashboardFinancialContext,
    int? totalTransaksiCount,
    int? totalPengirimanCount,
    int? totalPengeluaranCount,
    DateTime? referenceNow,
  }) {
    final sb = StringBuffer();
    final now = referenceNow ?? DateTime.now();
    sb.writeln('Waktu Referensi Sistem: ${now.toIso8601String().split("T").first}');
    sb.writeln('');

    // 0. Ringkasan Eksekutif & Finansial Resmi (Dashboard)
    if (dashboardFinancialContext != null &&
        dashboardFinancialContext.trim().isNotEmpty) {
      sb.writeln(dashboardFinancialContext.trim());
      sb.writeln('');
    }

    // 1. Data Tabel Saldo Kas & Modal
    if (saldoRingkasan != null) {
      sb.writeln('=== TABEL SALDO MODAL & KAS OPERASIONAL (saldo_modal, mutasi_saldo) ===');
      sb.writeln('Modal Awal / Total Top Up Masuk: Rp ${saldoRingkasan.totalTopup}');
      sb.writeln('Total Pemakaian Belanja TBS Tunai: Rp ${saldoRingkasan.totalPemakaian}');
      sb.writeln('Sisa Saldo Kas Operasional Saat Ini: Rp ${saldoRingkasan.sisaSaldo}');
      sb.writeln('');
    }

    // 2. Data Tabel Master Penjual / Petani
    if (penjualList != null && penjualList.isNotEmpty) {
      sb.writeln('=== TABEL MASTER PENJUAL / PETANI SAWIT (penjual) ===');
      sb.writeln('Total Petani Terdaftar: ${penjualList.length} orang');
      final namaPetani = penjualList.take(25).map((p) => '${p.nama} (${p.isActive ? "Aktif" : "Nonaktif"})').join(', ');
      sb.writeln('Sampel Daftar Petani (maks 25): $namaPetani');
      if (penjualList.length > 25) {
        sb.writeln('Catatan: Masih ada ${penjualList.length - 25} petani lainnya; gunakan tool `cari_petani_penjual` untuk mencari nama spesifik.');
      }
      sb.writeln('');
    }

    // 3. Data Tabel Master Jenis Buah TBS
    if (jenisBuahList != null && jenisBuahList.isNotEmpty) {
      sb.writeln('=== TABEL MASTER JENIS BUAH KELAPA SAWIT (jenis_buah) ===');
      final jbStr = jenisBuahList.map((j) => '${j.nama} (${j.kode})').join(', ');
      sb.writeln('Jenis TBS Diterima: $jbStr');
      sb.writeln('');
    }

    // 4. Sampel Transaksi Pembelian TBS Terbaru (dibatasi paginasi awal agar prompt ringan)
    final realTotalTrx = totalTransaksiCount ?? transaksiList.length;
    sb.writeln('=== SAMPEL TRANSAKSI PEMBELIAN TBS TERBARU (transaksi, v_transaksi_ringkasan) ===');
    sb.writeln('Cakupan Sampel: ${transaksiList.length} transaksi terbaru dari total $realTotalTrx transaksi di database.');
    if (realTotalTrx > transaksiList.length) {
      sb.writeln('PENTING: Angka akumulasi sampel di bawah HANYA mewakili ${transaksiList.length} transaksi terbaru. Untuk total/riwayat di luar sampel ini, gunakan tool `query_transaksi_pembelian` atau `get_rekap_finansial_periode`.');
    }

    Decimal totalKgBeliSampel = Decimal.zero;
    Decimal totalRpBeliSampel = Decimal.zero;
    int cancelledInSample = 0;
    DateTime? tglTerlama;
    DateTime? tglTerbaru;

    for (final t in transaksiList) {
      if (t.isDibatalkan) {
        cancelledInSample++;
      } else {
        totalKgBeliSampel += t.totalBeratBersihKg;
        totalRpBeliSampel += t.totalNilai;
      }
      if (tglTerlama == null || t.tanggalTransaksi.isBefore(tglTerlama)) {
        tglTerlama = t.tanggalTransaksi;
      }
      if (tglTerbaru == null || t.tanggalTransaksi.isAfter(tglTerbaru)) {
        tglTerbaru = t.tanggalTransaksi;
      }
    }

    final avgHargaBeli = totalKgBeliSampel > Decimal.zero
        ? (totalRpBeliSampel / totalKgBeliSampel).toDecimal(scaleOnInfinitePrecision: 2)
        : Decimal.zero;

    sb.writeln('Akumulasi Sampel Aktif (${transaksiList.length - cancelledInSample} selesai, $cancelledInSample dibatalkan): $totalKgBeliSampel kg | Rp $totalRpBeliSampel');
    sb.writeln('Rata-rata Harga Beli Sampel Terbaru: Rp $avgHargaBeli /kg');
    if (tglTerlama != null && tglTerbaru != null) {
      sb.writeln(
          'Rentang Tanggal Sampel: ${tglTerlama.toIso8601String().split("T").first} s/d ${tglTerbaru.toIso8601String().split("T").first}');
    }
    sb.writeln('\nRincian 30 Transaksi Pembelian Terbaru:');
    for (final t in transaksiList.take(30)) {
      sb.writeln(
          '- Nota: ${t.kodeTransaksi} | Petani: ${t.namaPenjual} | Berat Bersih: ${t.totalBeratBersihKg} kg | Bayar: Rp ${t.totalNilai} | Status: ${t.status} | Tanggal: ${t.tanggalTransaksi.toIso8601String().split("T").first}');
    }
    sb.writeln('');

    // 5. Sampel Pengiriman Penjualan ke Pabrik PKS Terbaru
    final realTotalKrm = totalPengirimanCount ?? pengirimanList.length;
    sb.writeln('=== SAMPEL PENGIRIMAN & PENJUALAN KE PABRIK (pengiriman_pabrik) ===');
    sb.writeln('Cakupan Sampel: ${pengirimanList.length} pengiriman terbaru dari total $realTotalKrm pengiriman di database.');
    Decimal totalKgKirimSampel = Decimal.zero;
    Decimal totalKgBersihPksSampel = Decimal.zero;
    Decimal totalRpJualSampel = Decimal.zero;
    int selesaiCount = 0;

    for (final k in pengirimanList) {
      totalKgKirimSampel += k.beratDikirimKg;
      final bersih = k.beratBersihKg ?? k.beratDiterimaKg ?? Decimal.zero;
      totalKgBersihPksSampel += bersih;
      final nilaiJual = k.totalNilaiJual ?? Decimal.zero;
      totalRpJualSampel += nilaiJual;
      if (k.isSelesai) selesaiCount++;
    }

    final avgHargaJualPks = totalKgBersihPksSampel > Decimal.zero && totalRpJualSampel > Decimal.zero
        ? (totalRpJualSampel / totalKgBersihPksSampel).toDecimal(scaleOnInfinitePrecision: 2)
        : Decimal.zero;

    sb.writeln('Pengiriman Selesai dalam Sampel: $selesaiCount dari ${pengirimanList.length} pengiriman (${pengirimanList.length - selesaiCount} masih dikirim/belum final)');
    sb.writeln('Tonase Kirim Sampel: $totalKgKirimSampel kg | Tonase Bersih PKS Sampel: $totalKgBersihPksSampel kg');
    sb.writeln('Nilai Omzet Penjualan Sampel: Rp $totalRpJualSampel');
    if (avgHargaJualPks > Decimal.zero) {
      sb.writeln('Rata-rata Harga Jual PKS (Sampel Selesai): Rp $avgHargaJualPks /kg');
    }
    sb.writeln('\nRincian 30 Pengiriman Pabrik Terbaru:');
    for (final k in pengirimanList.take(30)) {
      final pabrikName = k.pabrik?.nama ?? k.pabrikId;
      final tgl = k.tanggalKirim.toIso8601String().split('T').first;
      final hargaStr = k.hargaJualPerKg != null ? 'Rp ${k.hargaJualPerKg}/kg' : 'Belum diisi';
      final nilaiStr = k.totalNilaiJual != null ? 'Rp ${k.totalNilaiJual}' : 'Rp 0';
      sb.writeln(
          '- DO/SPK: ${k.kodePengiriman} | Pabrik: $pabrikName | Tanggal: $tgl | Kirim: ${k.beratDikirimKg} kg | Diterima PKS: ${k.beratDiterimaKg ?? 0} kg | Sortasi: ${k.persentasePotonganPabrik ?? 0}% | Bersih PKS: ${k.beratBersihKg ?? 0} kg | Harga Jual PKS: $hargaStr | Total Nilai Jual: $nilaiStr | Status: ${k.status}');
    }
    sb.writeln('');

    // 6. Data Master Pabrik Rekanan
    sb.writeln('=== DATA MASTER PABRIK (PKS) REKANAN ===');
    for (final p in pabrikList) {
      sb.writeln(
          '- Pabrik: ${p.nama} | Alamat: ${p.alamat ?? '-'} | Kontak: ${p.kontak ?? '-'} | Aktif: ${p.isActive}');
    }
    sb.writeln('');

    // 7. Sampel Biaya Operasional Ram
    final realTotalExp = totalPengeluaranCount ?? pengeluaranList.length;
    sb.writeln('=== SAMPEL PENGELUARAN BIAYA OPERASIONAL RAM (pengeluaran) ===');
    sb.writeln('Cakupan Sampel: ${pengeluaranList.length} pengeluaran terbaru dari total $realTotalExp catatan di database.');
    Decimal totalBiayaOpsSampel = Decimal.zero;
    for (final o in pengeluaranList) {
      totalBiayaOpsSampel += o.nominal;
    }
    sb.writeln('Akumulasi Biaya Operasional Sampel: Rp $totalBiayaOpsSampel\n');
    sb.writeln('Rincian 25 Pengeluaran Terbaru:');
    for (final o in pengeluaranList.take(25)) {
      final tgl = o.tanggalPengeluaran.toIso8601String().split('T').first;
      sb.writeln(
          '- Biaya: ${o.jenisPengeluaranNama ?? 'Operasional'} | Keterangan: ${o.keterangan ?? '-'} | Nominal: Rp ${o.nominal} | Tanggal: $tgl');
    }

    return sb.toString();
  }
}
