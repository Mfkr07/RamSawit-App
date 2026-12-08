import 'package:decimal/decimal.dart';

/// Formatter utilitas untuk berat buah kelapa sawit (kg).
/// Mengikuti aturan AGENTS.md:
/// - Presisi 2 desimal
/// - Format Indonesia: koma (,) untuk desimal, titik (.) untuk ribuan
/// - Disertai suffix satuan ' kg' (contoh: 1.250,50 kg)
class WeightFormatter {
  /// Format Decimal, num, atau string ke format berat Indonesia (contoh: 1.250,50 kg)
  /// tanpa konversi ke tipe double untuk mencegah floating-point loss.
  static String format(dynamic value, {bool includeUnit = true}) {
    if (value == null) return includeUnit ? '0,00 kg' : '0,00';
    Decimal? dec;

    if (value is Decimal) {
      dec = value;
    } else if (value is num) {
      dec = Decimal.tryParse(value.toString());
    } else if (value is String) {
      dec = Decimal.tryParse(value);
    }

    if (dec == null) return includeUnit ? '0,00 kg' : '0,00';

    final isNegative = dec < Decimal.zero;
    final absDec = dec.abs();
    final parts = absDec.toString().split('.');
    final intPart = parts[0];
    final fracPart =
        (parts.length > 1 ? parts[1] : '').padRight(2, '0').substring(0, 2);

    final buffer = StringBuffer();
    for (int i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(intPart[i]);
    }

    final formattedInt = buffer.toString();
    final formatted = '$formattedInt,$fracPart';
    final sign = isNegative ? '-' : '';

    return includeUnit ? '$sign$formatted kg' : '$sign$formatted';
  }

  /// Parsing input berat dari UI (contoh: '1.250,50', '1250.50', '1.250') menjadi Decimal.
  static Decimal? parse(String input) {
    var s = input
        .replaceAll(RegExp(r'kg', caseSensitive: false), '')
        .replaceAll(' ', '')
        .trim();
    if (s.isEmpty) return null;

    if (s.contains(',')) {
      // Format Indonesia: titik adalah pemisah ribuan, koma adalah desimal
      s = s.replaceAll('.', '').replaceAll(',', '.');
    } else if (s.contains('.')) {
      final parts = s.split('.');
      if (parts.length > 2) {
        // Lebih dari 1 titik (contoh: '1.250.000') -> pemisah ribuan
        s = s.replaceAll('.', '');
      } else {
        final beforeDot = parts[0];
        final afterDot = parts[1];
        // Jika diikuti tepat 3 digit dan bagian depan bukan 0 (contoh: '1.250'),
        // perlakukan sebagai pemisah ribuan Indonesia.
        // Jika 1-2 digit (contoh: '1250.50' atau '12.5'), biarkan sebagai desimal.
        if (afterDot.length == 3 &&
            beforeDot != '0' &&
            beforeDot != '-0' &&
            beforeDot.isNotEmpty) {
          s = '$beforeDot$afterDot';
        }
      }
    }

    return Decimal.tryParse(s);
  }
}
