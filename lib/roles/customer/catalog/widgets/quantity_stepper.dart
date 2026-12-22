import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_icon.dart';

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _button(
          AppIcons.minus,
          'Kurangi porsi',
          value > 1 ? () => onChanged(value - 1) : null,
        ),
        SizedBox(
          width: 84,
          child: Text(
            '$value',
            textAlign: TextAlign.center,
            style: AppTextStyles.subtitle,
          ),
        ),
        _button(AppIcons.plus, 'Tambah porsi', () => onChanged(value + 1)),
      ],
    );
  }

  Widget _button(String icon, String label, VoidCallback? onTap) {
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: AppColors.primary.withValues(alpha: onTap == null ? 0.5 : 1),
        borderRadius: BorderRadius.circular(9),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: 41,
            child: Center(child: AppIcon(icon, size: 26, color: Colors.white)),
          ),
        ),
      ),
    );
  }
}
