import 'package:flutter_test/flutter_test.dart';
import 'package:siburgi/core/utils/currency_formatter.dart';

void main() {
  test('memformat angka menjadi rupiah', () {
    expect(formatRupiah(0), 'Rp 0');
    expect(formatRupiah(500), 'Rp 500');
    expect(formatRupiah(5000), 'Rp 5.000');
    expect(formatRupiah(24000), 'Rp 24.000');
    expect(formatRupiah(1250000), 'Rp 1.250.000');
    expect(formatRupiah(-3000), '-Rp 3.000');
  });
}
