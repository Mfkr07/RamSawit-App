import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:transaksi_sawit_app/core/services/app_update_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('AppUpdateInfo & AppUpdateService Tests', () {
    test('fromJson parses correctly and detects newer version', () {
      final json = {
        'latest_version': '2.6.0',
        'version_code': 2600,
        'min_supported_version': '2.0.0',
        'release_date': '2026-12-08',
        'release_notes': {
          'id': 'Catatan rilis bahasa Indonesia',
        },
        'changelog': [
          'Fitur A',
          'Perbaikan B',
        ],
        'downloads': {
          'android': {'url': 'downloads/app.apk'},
          'windows': {'url': 'downloads/app.zip'},
        },
      };

      final info = AppUpdateInfo.fromJson(json, '2.5.10');
      expect(info.latestVersion, equals('2.6.0'));
      expect(info.versionCode, equals(2600));
      expect(info.hasUpdate, isTrue);
      expect(info.releaseNotes, equals('Catatan rilis bahasa Indonesia'));
      expect(info.changelog.length, equals(2));
      expect(info.downloadApkUrl, equals('downloads/app.apk'));
      expect(info.downloadWindowsUrl, equals('downloads/app.zip'));
    });

    test('fromJson correctly identifies same or older version as hasUpdate false', () {
      final json = {
        'latest_version': '2.5.10',
        'version_code': 2510,
      };

      expect(AppUpdateInfo.fromJson(json, '2.5.10').hasUpdate, isFalse);
      expect(AppUpdateInfo.fromJson(json, '2.6.0').hasUpdate, isFalse);
    });

    test('semver comparison handles patch, minor, and major correctly', () {
      expect(AppUpdateInfo.fromJson({'latest_version': '2.5.11'}, '2.5.10').hasUpdate, isTrue);
      expect(AppUpdateInfo.fromJson({'latest_version': '2.6.0'}, '2.5.10').hasUpdate, isTrue);
      expect(AppUpdateInfo.fromJson({'latest_version': '3.0.0'}, '2.5.10').hasUpdate, isTrue);
      expect(AppUpdateInfo.fromJson({'latest_version': '2.4.9'}, '2.5.10').hasUpdate, isFalse);
    });

    test('persists custom portal URL lazily via SharedPreferences and resolves download URLs', () async {
      final service = AppUpdateService();
      expect(await service.loadPortalUrl(), equals(AppUpdateService.defaultPortalUrl));

      await service.setPortalUrl('https://custom-portal.example.com/');
      expect(service.getPortalUrl(), equals('https://custom-portal.example.com/'));

      final secondInstance = AppUpdateService();
      expect(
        await secondInstance.loadPortalUrl(),
        equals('https://custom-portal.example.com/'),
      );

      final info = AppUpdateInfo.fromJson({
        'latest_version': '2.6.0',
        'downloads': {
          'android': {'url': 'downloads/RamSawit_arm64.apk'},
          'windows': {'url': 'downloads/RamSawit_Windows.zip'},
        },
      }, '2.5.10');

      final resolved = secondInstance.resolveDownloadUrl(info);
      expect(
        resolved.startsWith('https://custom-portal.example.com/downloads/RamSawit_'),
        isTrue,
      );

      final mockClient = MockClient((req) async {
        expect(req.url.toString(), equals('https://custom-portal.example.com/version.json'));
        return http.Response(
          jsonEncode({'latest_version': '99.0.0', 'version_code': 99000}),
          200,
        );
      });

      final fetched = await secondInstance.checkForUpdate(httpClient: mockClient);
      expect(fetched, isNotNull);
      expect(fetched!.hasUpdate, isTrue);
      expect(fetched.latestVersion, equals('99.0.0'));
    });
  });
}
