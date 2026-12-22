import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../shell/widgets/customer_nav_bar.dart';
import '../../state/customer_store.dart';
import '../flows/checkout_flow.dart';
import '../models/order.dart';
import '../widgets/order_card.dart';

class OrderListScreen extends StatelessWidget {
  const OrderListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = CustomerScope.watch(context);
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          ColoredBox(
            color: Colors.white,
            child: SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 14, 20, 24),
                    child: Text('Orderan Saya', style: AppTextStyles.heading),
                  ),
                  TabBar(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicatorColor: AppColors.primary,
                    indicatorWeight: 1.5,
                    dividerColor: AppColors.field,
                    labelColor: AppColors.primary,
                    unselectedLabelColor: AppColors.text,
                    labelStyle: AppTextStyles.subtitle.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                    tabs: const [
                      Tab(text: 'Berlangsung'),
                      Tab(text: 'Riwayat'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                _OrderList(
                  orders: store.activeOrders,
                  emptyMessage: 'Belum ada pesanan berlangsung',
                ),
                _OrderList(
                  orders: store.finishedOrders,
                  emptyMessage: 'Belum ada riwayat pesanan',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderList extends StatelessWidget {
  const _OrderList({required this.orders, required this.emptyMessage});

  final List<Order> orders;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return Center(child: Text(emptyMessage, style: AppTextStyles.body));
    }
    return ListView.separated(
      padding: EdgeInsets.fromLTRB(
        20,
        14,
        20,
        CustomerNavBar.height + MediaQuery.paddingOf(context).bottom + 12,
      ),
      itemCount: orders.length,
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final order = orders[index];
        void open(String route) =>
            Navigator.of(context).pushNamed(route, arguments: order.id);
        return OrderCard(
          order: order,
          onDetail: () => open(AppRoutes.orderDetail),
          onTrack: () => open(AppRoutes.orderTracking),
          onCancel: () => confirmCancelOrder(context, order.id),
        );
      },
    );
  }
}
