import 'package:flutter/material.dart';

import '../../../../shared/widgets/page_header.dart';
import '../../shell/widgets/customer_nav_bar.dart';
import '../../state/customer_store.dart';
import '../data/notification_data.dart';
import '../widgets/notification_card.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = CustomerScope.watch(context);
    return Scaffold(
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const PageHeader(title: 'Notifikasi'),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  0,
                  20,
                  CustomerNavBar.height + 16,
                ),
                itemCount: sampleNotifications.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (_, index) =>
                    NotificationCard(notification: sampleNotifications[index]),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomerNavBar(
        current: store.tab,
        onSelected: (tab) {
          store.selectTab(tab);
          Navigator.of(context).pop();
        },
      ),
    );
  }
}
