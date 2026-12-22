import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_icon.dart';
import '../../../../shared/widgets/page_header.dart';
import '../../order/widgets/order_status_steps.dart';
import '../../state/customer_store.dart';
import '../widgets/tracking_map.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final address = CustomerScope.watch(context).selectedAddress;
    final padding = MediaQuery.paddingOf(context);
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final mapHeight =
              constraints.maxWidth *
              TrackingMap.imageHeight /
              TrackingMap.imageWidth;
          final sheetTop = mapHeight - 24;
          return SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Stack(
              children: [
                const TrackingMap(),
                const SafeArea(child: PageHeader(title: 'Lacak Pesanan')),
                Container(
                  margin: EdgeInsets.only(top: sheetTop),
                  constraints: BoxConstraints(
                    minHeight: (constraints.maxHeight - sheetTop).clamp(
                      0,
                      double.infinity,
                    ),
                  ),
                  padding: EdgeInsets.fromLTRB(20, 24, 20, 28 + padding.bottom),
                  decoration: const BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                    boxShadow: [
                      BoxShadow(color: Color(0x33000000), blurRadius: 5),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Status Pesanan',
                        style: AppTextStyles.subtitle,
                      ),
                      const SizedBox(height: 16),
                      const OrderStatusSteps(current: OrderStep.delivering),
                      const SizedBox(height: 16),
                      _LocationCard(
                        detail: address?.detail ?? 'Alamat belum dipilih',
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Estimasi sampai',
                              style: AppTextStyles.subtitle,
                            ),
                          ),
                          Text(
                            '10 Menit',
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _LocationCard extends StatelessWidget {
  const _LocationCard({required this.detail});

  final String detail;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 16, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primaryLight),
      ),
      child: Row(
        children: [
          const AppIcon(AppIcons.location, size: 36, color: AppColors.primary),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Lokasi Anda',
                  style: AppTextStyles.bodySmall.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(detail, style: AppTextStyles.caption),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
