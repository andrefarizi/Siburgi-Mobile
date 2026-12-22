import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../models/order.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112,
      height: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: status == OrderStatus.unpaid ? AppColors.unpaid : AppColors.pale,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        status.label,
        style: AppTextStyles.caption.copyWith(height: 1.2),
      ),
    );
  }
}
