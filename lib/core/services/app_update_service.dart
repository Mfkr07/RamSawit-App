import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

/// Informasi rilis pembaruan aplikasi dari portal version.json
class AppUpdateInfo {
  final String latestVersion;
  final int versionCode;
  final String minSupportedVersion;
  final String releaseDate;
  final List<String> changelog;
  final String releaseNotes;
  final String? downloadApkUrl;
  final String? downloadWindowsUrl;
  final bool hasUpdate;

  const AppUpdateInfo({
    required this.latestVersion,
    required this.versionCode,
    required this.minSupportedVersion,
    required this.releaseDate,
    required this.changelog,
    required this.releaseNotes,
    this.downloadApkUrl,
    this.downloadWindowsUrl,
    required this.hasUpdate,
  });

  factory AppUpdateInfo.fromJson(
    Map<String, dynamic> json,
    String currentVersion,
  ) {
    final latestVer = (json['latest_version'] as String?) ?? '2.5.4';
    final hasNewVersion = _compareVersions(latestVer, currentVersion) > 0;

    final downloads = json['downloads'] as Map<String, dynamic>? ?? {};
    final android = downloads['android'] as Map<String, dynamic>? ?? {};
    final windows = downloads['windows'] as Map<String, dynamic>? ?? {};

    final notes = json['release_notes'] as Map<String, dynamic>? ?? {};
    final noteId = (notes['id'] as String?) ?? '';

    final rawChangelog = json['changelog'];
    final changelogList = rawChangelog is List
        ? rawChangelog.map((e) => e.toString()).toList()
        : <String>[];

    return AppUpdateInfo(
      latestVersion: latestVer,
      versionCode: (json['version_code'] as num?)?.toInt() ?? 0,
      minSupportedVersion:
          (json['min_supported_version'] as String?) ?? '2.0.0',
      releaseDate: (json['release_date'] as String?) ?? '',
      changelog: changelogList,
      releaseNotes: noteId,
      downloadApkUrl: android['url'] as String?,
      downloadWindowsUrl: windows['url'] as String?,
      hasUpdate: hasNewVersion,
    );
  }

  /// Membandingkan semver vA vs vB (> 0 jika vA > vB, < 0 jika vA < vB, 0 jika sama)
  static int _compareVersions(String vA, String vB) {
    try {
      final cleanA = vA.replaceAll(RegExp(r'[^0-9.]'), '');
      final cleanB = vB.replaceAll(RegExp(r'[^0-9.]'), '');
      final partsA =
          cleanA.split('.').map((e) => int.tryParse(e) ?? 0).toList();
      final partsB =
          cleanB.split('.').map((e) => int.tryParse(e) ?? 0).toList();

      final maxLen =
          partsA.length > partsB.length ? partsA.length : partsB.length;
      for (var i = 0; i < maxLen; i++) {
        final a = i < partsA.length ? partsA[i] : 0;
        final b = i < partsB.length ? partsB[i] : 0;
        if (a > b) return 1;
        if (a < b) return -1;
      }
      return 0;
    } catch (_) {
      return 0;
    }
  }
}

/// Service untuk mengecek versi terbaru dari Portal Web RamSawit
class AppUpdateService {
  static const String currentAppVersion = '2.5.10';
  static const String _keyPortalUrl = 'ramsawit_portal_update_url';
  static const String defaultPortalUrl = 'https://ramsawit-portal.vercel.app';

  final SharedPreferences? _prefs;
  String? _cachedPortalUrl;

  AppUpdateService([this._prefs]);

  /// Mendapatkan endpoint portal URL secara sinkron (dari cache / injected prefs)
  String getPortalUrl() {
    if (_cachedPortalUrl != null && _cachedPortalUrl!.isNotEmpty) {
      return _cachedPortalUrl!;
    }
    final stored = _prefs?.getString(_keyPortalUrl)?.trim();
    if (stored != null && stored.isNotEmpty) {
      return stored;
    }
    return defaultPortalUrl;
  }

  /// Memuat portal URL secara asinkron dengan fallback lazy SharedPreferences
  Future<String> loadPortalUrl() async {
    if (_cachedPortalUrl != null && _cachedPortalUrl!.isNotEmpty) {
      return _cachedPortalUrl!;
    }
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    final stored = prefs.getString(_keyPortalUrl)?.trim();
    if (stored != null && stored.isNotEmpty) {
      _cachedPortalUrl = stored;
      return stored;
    }
    return defaultPortalUrl;
  }

  /// Menyimpan konfigurasi portal URL kustom secara persisten
  Future<void> setPortalUrl(String url) async {
    final trimmed = url.trim();
    _cachedPortalUrl = trimmed.isEmpty ? null : trimmed;
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    if (trimmed.isEmpty) {
      await prefs.remove(_keyPortalUrl);
    } else {
      await prefs.setString(_keyPortalUrl, trimmed);
    }
  }

  /// Menghasilkan URL unduhan penuh berdasarkan platform saat ini
  String resolveDownloadUrl(AppUpdateInfo info, {String? portalBaseUrl}) {
    final base = portalBaseUrl ?? getPortalUrl();
    final cleanBase =
        base.endsWith('/') ? base.substring(0, base.length - 1) : base;
    final rawTarget = (!kIsWeb && Platform.isAndroid)
        ? info.downloadApkUrl
        : info.downloadWindowsUrl;

    if (rawTarget == null || rawTarget.trim().isEmpty) {
      return cleanBase;
    }
    final trimmed = rawTarget.trim();
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      return trimmed;
    }
    final cleanPath =
        trimmed.startsWith('/') ? trimmed.substring(1) : trimmed;
    return '$cleanBase/$cleanPath';
  }

  /// Mengecek pembaruan aplikasi ke endpoint portal
  Future<AppUpdateInfo?> checkForUpdate({
    String? customUrl,
    http.Client? httpClient,
  }) async {
    final base = customUrl ?? await loadPortalUrl();
    final cleanBase =
        base.endsWith('/') ? base.substring(0, base.length - 1) : base;
    final url = Uri.parse('$cleanBase/version.json');
    final client = httpClient ?? http.Client();

    try {
      final response =
          await client.get(url).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return AppUpdateInfo.fromJson(data, currentAppVersion);
      }
    } catch (e) {
      debugPrint('[AppUpdateService] Cek pembaruan gagal atau offline: $e');
    } finally {
      if (httpClient == null) {
        client.close();
      }
    }
    return null;
  }

  /// Menampilkan dialog notifikasi pembaruan jika tersedia
  static void showUpdateAvailableDialog(
    BuildContext context,
    AppUpdateInfo info, {
    String? portalBaseUrl,
  }) {
    final service = AppUpdateService();
    final targetUrl = service.resolveDownloadUrl(
      info,
      portalBaseUrl: portalBaseUrl,
    );

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F62FE).withAlpha(25),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: const Icon(
                  Icons.system_update_alt,
                  color: Color(0xFF0F62FE),
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pembaruan Tersedia',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Versi terbaru: v${info.latestVersion} (Saat ini: v$currentAppVersion)',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          content: SizedBox(
            width: 440,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (info.releaseNotes.isNotEmpty) ...[
                    Text(
                      info.releaseNotes,
                      style: const TextStyle(fontSize: 13, height: 1.4),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (info.changelog.isNotEmpty) ...[
                    const Text(
                      'Daftar Perubahan:',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    ...info.changelog.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '• ',
                              style: TextStyle(
                                color: Color(0xFF0F62FE),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                item,
                                style: const TextStyle(
                                  fontSize: 12,
                                  height: 1.3,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(2),
                      border: Border.all(color: Colors.blue.shade100),
                    ),
                    child: Text(
                      (!kIsWeb && Platform.isAndroid)
                          ? 'Paket APK Android siap diunduh langsung melalui browser perangkat.'
                          : 'Paket rilis Windows (.ZIP) siap diunduh langsung melalui browser.',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.blue.shade900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text(
                'Nanti Saja',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0F62FE),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              onPressed: () async {
                Navigator.of(ctx).pop();
                final messenger = ScaffoldMessenger.of(context);
                final uri = Uri.tryParse(targetUrl);
                var launched = false;
                if (uri != null) {
                  try {
                    launched = await launchUrl(
                      uri,
                      mode: LaunchMode.externalApplication,
                    );
                  } catch (_) {
                    launched = false;
                  }
                }
                if (!launched) {
                  messenger.showSnackBar(
                    SnackBar(
                      content: Text(
                        'Buka browser untuk mengunduh v${info.latestVersion}: $targetUrl',
                      ),
                      duration: const Duration(seconds: 5),
                    ),
                  );
                }
              },
              child: const Text('Unduh Pembaruan'),
            ),
          ],
        );
      },
    );
  }
}

/// Provider instance AppUpdateService
final appUpdateServiceProvider = Provider<AppUpdateService>((ref) {
  return AppUpdateService();
});
