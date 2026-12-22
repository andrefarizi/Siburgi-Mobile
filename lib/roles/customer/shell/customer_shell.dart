import 'package:flutter/material.dart';

import '../catalog/screens/catalog_screen.dart';
import '../home/screens/home_screen.dart';
import '../order/screens/order_list_screen.dart';
import '../profile/screens/profile_screen.dart';
import '../state/customer_store.dart';
import 'customer_tab.dart';
import 'widgets/customer_nav_bar.dart';

/// Kerangka utama pelanggan: empat tab dengan navigasi bawah.
class CustomerShell extends StatelessWidget {
  const CustomerShell({super.key});

  @override
  Widget build(BuildContext context) {
    final store = CustomerScope.watch(context);
    return PopScope(
      canPop: store.tab == CustomerTab.home,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) store.selectTab(CustomerTab.home);
      },
      child: Scaffold(
        extendBody: true,
        body: IndexedStack(
          index: store.tab.index,
          children: const [
            HomeScreen(),
            CatalogScreen(),
            OrderListScreen(),
            ProfileScreen(),
          ],
        ),
        bottomNavigationBar: CustomerNavBar(
          current: store.tab,
          onSelected: store.selectTab,
        ),
      ),
    );
  }
}
