import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:siburgi/app/app.dart';
import 'package:siburgi/app/routes/app_routes.dart';
import 'package:siburgi/roles/customer/catalog/data/menu_data.dart';
import 'package:siburgi/roles/customer/catalog/models/menu_detail_args.dart';
import 'package:siburgi/roles/customer/shell/customer_tab.dart';
import 'package:siburgi/roles/customer/state/customer_store.dart';

/// Memastikan semua layar tampil tanpa overflow di berbagai ukuran.
void main() {
  const devices = {
    'HP kecil': (Size(320, 568), 1.0),
    'HP umum': (Size(360, 800), 1.0),
    'HP umum dengan teks besar': (Size(360, 800), 1.3),
    'ukuran desain': (Size(402, 874), 1.0),
    'tablet': (Size(800, 1280), 1.0),
  };

  const routes = <(String, Object?)>[
    (AppRoutes.onboarding, null),
    (AppRoutes.login, null),
    (AppRoutes.register, null),
    (AppRoutes.notifications, null),
    (AppRoutes.menuDetail, MenuDetailArgs(item: MenuData.chessBurger)),
    (AppRoutes.menuDetail, MenuDetailArgs(item: MenuData.pepsi)),
    (AppRoutes.menuDetail, MenuDetailArgs(item: MenuData.nugget)),
    (AppRoutes.racikBurger, null),
    (AppRoutes.orderDetail, 'order-1'),
    (AppRoutes.orderDetail, 'order-4'),
    (AppRoutes.orderDetail, 'order-5'),
    (AppRoutes.orderTracking, 'order-1'),
    (AppRoutes.personalInfo, null),
    (AppRoutes.addresses, null),
    (AppRoutes.addAddress, null),
  ];

  for (final MapEntry(key: name, value: (size, textScale)) in devices.entries) {
    testWidgets('semua layar muat di $name', (tester) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = size;
      addTearDown(tester.view.reset);
      tester.platformDispatcher.textScaleFactorTestValue = textScale;
      addTearDown(tester.platformDispatcher.clearAllTestValues);

      await tester.pumpWidget(
        const SiBurgiApp(initialRoute: AppRoutes.customerShell),
      );
      await tester.pumpAndSettle();
      final element = tester.element(find.byType(Navigator).first);
      final store = CustomerScope.read(element);
      final navigator = tester.state<NavigatorState>(
        find.byType(Navigator).first,
      );

      for (final tab in CustomerTab.values) {
        store.selectTab(tab);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: 'tab ${tab.name}');
      }

      for (final (route, arguments) in routes) {
        navigator.pushNamed(route, arguments: arguments);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: route);
        navigator.pop();
        await tester.pumpAndSettle();
      }
    });
  }
}
