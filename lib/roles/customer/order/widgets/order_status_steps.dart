import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_icon.dart';

enum OrderStep {
  cooking('Pembuatan', AppIcons.cook),
  delivering('Pengiriman', AppIcons.delivery),
  finished('Selesai', AppIcons.homeRound);

  const OrderStep(this.label, this.icon);

  final String label;
  final String icon;
}

/// Tahapan pesanan: Pembuatan, Pengiriman, Selesai.
class OrderStatusSteps extends StatelessWidget {
  const OrderStatusSteps({super.key, required this.current});

  final OrderStep current;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final step in OrderStep.values) ...[
          if (step.index > 0)
            Expanded(
              child: Container(
                height: 1.6,
                margin: const EdgeInsets.fromLTRB(10, 0, 10, 4),
                color: _color(step),
              ),
            ),
          Column(
            children: [
              AppIcon(step.icon, size: 26, color: _color(step)),
              Text(
                step.label,
                style: AppTextStyles.caption.copyWith(color: _color(step)),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Color _color(OrderStep step) =>
      step.index <= current.index ? AppColors.primaryDark : AppColors.inactive;
}
