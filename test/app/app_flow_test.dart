import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:siburgi/app/app.dart';
import 'package:siburgi/app/routes/app_routes.dart';
import 'package:siburgi/roles/customer/home/screens/home_screen.dart';
import 'package:siburgi/roles/customer/home/widgets/promo_card.dart';

void main() {
  Future<void> boot(
    WidgetTester tester, {
    String route = AppRoutes.customerShell,
  }) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(402, 874);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(SiBurgiApp(initialRoute: route));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('splash, onboarding, daftar, lalu masuk ke beranda', (
    tester,
  ) async {
    await boot(tester, route: AppRoutes.splash);
    expect(find.text('Welcome to SiBurgi'), findsOneWidget);
    for (var i = 0; i < 3; i++) {
      await tap(tester, find.text('Lanjut'));
    }
    await tap(tester, find.text('Mulai Sekarang'));
    expect(find.text('Selamat Kembali'), findsOneWidget);

    await tap(tester, find.text('Daftar'));
    expect(find.text('Selamat Datang'), findsOneWidget);
    await tap(tester, find.text('Daftar'));
    expect(find.text('Akun Berhasil Dibuat!'), findsOneWidget);
    await tap(tester, find.text('Lanjutkan'));

    await tap(tester, find.text('Masuk'));
    expect(find.text('Selamat Datang Kembali!'), findsOneWidget);
    await tap(tester, find.text('Lanjutkan'));
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('pesan menu promo sampai bisa dilacak', (tester) async {
    await boot(tester);
    await tap(tester, find.byType(PromoCard).first);
    // 21.000 (promo) + 10.000 (minuman) + 3.000 (ongkir)
    expect(find.text('Rp 34.000'), findsOneWidget);

    await tap(tester, find.text('Order Sekarang'));
    await tap(tester, find.text('Lanjutkan'));
    await tap(tester, find.text('Gopay'));
    await tap(tester, find.text('Konfirmasi'));
    expect(find.text('Pesanan berhasil dibuat'), findsOneWidget);
    await tap(tester, find.text('Lanjutkan'));

    expect(find.text('Detail Order'), findsOneWidget);
    await tap(tester, find.text('Cek Status Pembayaran'));
    expect(find.text('Pembayaran Berhasil!'), findsOneWidget);
    await tap(tester, find.text('Lanjutkan'));
    await tap(tester, find.text('Lacak Pesanan'));
    expect(find.text('10 Menit'), findsOneWidget);
  });

  testWidgets('membatalkan pesanan dari detail order', (tester) async {
    await boot(tester);
    tester
        .state<NavigatorState>(find.byType(Navigator).first)
        .pushNamed(AppRoutes.orderDetail, arguments: 'order-2');
    await tester.pumpAndSettle();
    await tap(tester, find.text('Batalkan Pesanan'));
    expect(find.text('Batalkan Pesanan?'), findsOneWidget);
    await tap(tester, find.text('Kembali'));
    expect(find.text('Detail Order'), findsOneWidget);

    await tap(tester, find.text('Batalkan Pesanan'));
    await tap(tester, find.text('Konfirmasi'));
    expect(find.text('Detail Order'), findsNothing);
  });

  testWidgets('racik burger sampai rincian pesanan', (tester) async {
    await boot(tester);
    tester
        .state<NavigatorState>(find.byType(Navigator).first)
        .pushNamed(AppRoutes.racikBurger);
    await tester.pumpAndSettle();
    await tap(tester, find.text('Patty'));
    await tap(tester, find.text('Daging Sapi'));
    expect(find.text('Rp 15.000'), findsOneWidget);

    await tap(tester, find.text('Konfirmasi'));
    expect(find.text('Selesai Meracik?'), findsOneWidget);
    await tap(tester, find.text('Konfirmasi').last);
    expect(find.text('Detail Pesanan Anda'), findsOneWidget);
  });
}
