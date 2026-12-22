import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Memuat font asli, karena font bawaan test jauh lebih lebar dari Poppins.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final poppins = FontLoader('Poppins');
  for (final weight in const [
    '300Light',
    '400Regular',
    '500Medium',
    '600SemiBold',
    '700Bold',
  ]) {
    poppins.addFont(rootBundle.load('assets/fonts/Poppins_$weight.ttf'));
  }
  await poppins.load();
  await (FontLoader(
    'Baloo2',
  )..addFont(rootBundle.load('assets/fonts/Baloo2_700Bold.ttf'))).load();
  await testMain();
}
