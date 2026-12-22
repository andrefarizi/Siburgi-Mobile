import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import 'app_icon.dart';

/// Kotak centang membulat sesuai desain.
class AppCheckbox extends StatelessWidget {
  const AppCheckbox({super.key, required this.value, this.size = 20});

  final bool value;
  final double size;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: value ? AppColors.primary : AppColors.background,
        borderRadius: BorderRadius.circular(size * 0.3),
        border: Border.all(
          color: value ? AppColors.primary : AppColors.primaryLight,
          width: 1.2,
        ),
      ),
      child: value
          ? Center(
              child: AppIcon(
                AppIcons.check,
                size: size * 0.8,
                color: Colors.white,
              ),
            )
          : null,
    );
  }
}

/// [AppCheckbox] dengan label, seluruh baris bisa ditekan.
class AppCheckboxTile extends StatelessWidget {
  const AppCheckboxTile({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.labelStyle,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  final TextStyle? labelStyle;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: value,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => onChanged(!value),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppCheckbox(value: value),
              const SizedBox(width: 9),
              Text(label, style: labelStyle),
            ],
          ),
        ),
      ),
    );
  }
}
