import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:transaksi_sawit_app/core/utils/weight_formatter.dart';

void main() {
  group('WeightFormatter Parse & Format Precision Tests', () {
    test('parses Indonesian formatted weights with thousands dot and comma decimal', () {
      expect(WeightFormatter.parse('1.250,50 kg'), equals(Decimal.parse('1250.50')));
      expect(WeightFormatter.parse('1.250,50'), equals(Decimal.parse('1250.50')));
      expect(WeightFormatter.parse('15.000.000,75 KG'), equals(Decimal.parse('15000000.75')));
      expect(WeightFormatter.parse('500,5'), equals(Decimal.parse('500.5')));
    });

    test('parses dot-decimal weights accurately without multiplying by 100', () {
      expect(WeightFormatter.parse('1250.50'), equals(Decimal.parse('1250.50')));
      expect(WeightFormatter.parse('1250.50 kg'), equals(Decimal.parse('1250.50')));
      expect(WeightFormatter.parse('12.5'), equals(Decimal.parse('12.5')));
      expect(WeightFormatter.parse('0.75'), equals(Decimal.parse('0.75')));
      expect(WeightFormatter.parse('0.500'), equals(Decimal.parse('0.5')));
    });

    test('parses Indonesian whole-thousand dot format and plain integers', () {
      expect(WeightFormatter.parse('1.250'), equals(Decimal.parse('1250')));
      expect(WeightFormatter.parse('1.250.000'), equals(Decimal.parse('1250000')));
      expect(WeightFormatter.parse('8500 kg'), equals(Decimal.parse('8500')));
      expect(WeightFormatter.parse('0'), equals(Decimal.zero));
    });

    test('returns null for empty or invalid input', () {
      expect(WeightFormatter.parse(''), isNull);
      expect(WeightFormatter.parse('   kg '), isNull);
      expect(WeightFormatter.parse('bukan-angka'), isNull);
    });
  });
}
