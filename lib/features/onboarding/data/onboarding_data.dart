import '../../../core/constants/app_assets.dart';
import '../models/onboarding_page.dart';

const onboardingPages = [
  OnboardingPage(
    image: AppImages.burgiWave,
    title: 'Welcome to SiBurgi',
    description:
        'Aplikasi pemesanan burger yang cepat, mudah, dan tanpa ribet.',
  ),
  OnboardingPage(
    image: AppImages.onboardingOrder,
    title: 'Pesan Burger Lebih Praktis',
    description:
        'Pilih menu favorit, atur pesanan, dan lakukan pembayaran langsung '
        'dari aplikasi.',
  ),
  OnboardingPage(
    image: AppImages.onboardingAssistant,
    title: 'Dibantu Asisten SiBurgi',
    description:
        'SiBurgi siap membantu kamu memilih menu, melacak pesanan, dan '
        'mendapatkan promo menarik.',
  ),
  OnboardingPage(
    image: AppImages.onboardingStore,
    title: 'Siap Kapan Saja, Di Mana Saja',
    description:
        'Nikmati burger favoritmu dengan layanan cepat dan proses pemesanan '
        'yang efisien.',
  ),
];
