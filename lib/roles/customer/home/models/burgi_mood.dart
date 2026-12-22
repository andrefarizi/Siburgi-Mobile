import '../../../../core/constants/app_assets.dart';

/// Ekspresi Burgi di beranda. Berganti setiap kali maskot ditekan.
enum BurgiMood {
  idle(
    image: AppImages.burgiSmile,
    message: 'Tekan untuk interaksi dengan burgi',
    top: 478,
    height: 476,
  ),
  greeting(
    image: AppImages.burgiWave,
    message: '“Halo! Siap pesan burger hari ini?”',
    top: 402,
    height: 540,
  ),
  offering(
    image: AppImages.burgiHoldBurger,
    message: 'Burger favoritmu lagi nunggu, lho!',
    top: 402,
    height: 510,
  ),
  cheering(
    image: AppImages.burgiCheer,
    message: 'Yuk Bikin perut kamu bahagia',
    top: 446,
    height: 490,
  );

  const BurgiMood({
    required this.image,
    required this.message,
    required this.top,
    required this.height,
  });

  final String image;
  final String message;

  /// Posisi dan tinggi maskot pada latar selebar 690 satuan.
  final double top;
  final double height;

  BurgiMood get next => values[(index + 1) % values.length];
}
