import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../shared/widgets/app_button.dart';
import '../models/order.dart';
import 'status_chip.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.order,
    required this.onDetail,
    required this.onTrack,
    required this.onCancel,
  });

  final Order order;
  final VoidCallback onDetail;
  final VoidCallback onTrack;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final draft = order.draft;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primaryDarker),
      ),
      child: Column(
        children: [
          Container(
            color: AppColors.cream,
            padding: const EdgeInsets.fromLTRB(20, 8, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(draft.category, style: AppTextStyles.subtitle),
                ),
                StatusChip(status: order.status),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 18, 18),
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 88,
                      height: 78,
                      child: Image.asset(draft.image, fit: BoxFit.contain),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              draft.title,
                              style: AppTextStyles.title,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Total Harga',
                            style: AppTextStyles.caption,
                          ),
                          Text(
                            formatRupiah(draft.total),
                            style: AppTextStyles.subtitle.copyWith(
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(child: _buildSecondaryAction()),
                    const SizedBox(width: 14),
                    Expanded(
                      child: AppButton(
                        label: 'Detail',
                        height: 41,
                        onPressed: onDetail,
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
  }

  Widget _buildSecondaryAction() => switch (order.status) {
    OrderStatus.done => const SizedBox.shrink(),
    OrderStatus.paid => AppButton(
      label: 'Lacak Pesanan',
      height: 41,
      variant: AppButtonVariant.outlined,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      onPressed: onTrack,
    ),
    OrderStatus.unpaid => AppButton(
      label: 'Batalkan',
      height: 41,
      variant: AppButtonVariant.outlined,
      onPressed: onCancel,
    ),
  };
}
