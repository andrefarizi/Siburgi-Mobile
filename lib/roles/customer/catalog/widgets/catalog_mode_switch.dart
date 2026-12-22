import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

enum CatalogMode {
  menu('Pilih Menu'),
  racik('Racik Burger');

  const CatalogMode(this.label);

  final String label;
}

/// Dua tombol untuk berpindah antara daftar menu dan racik burger.
class CatalogModeSwitch extends StatelessWidget {
  const CatalogModeSwitch({
    super.key,
    required this.current,
    required this.onChanged,
  });

  final CatalogMode current;
  final ValueChanged<CatalogMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final mode in CatalogMode.values) ...[
          if (mode.index > 0) const SizedBox(width: 20),
          Expanded(child: _buildButton(mode)),
        ],
      ],
    );
  }

  Widget _buildButton(CatalogMode mode) {
    final selected = mode == current;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.primary : AppColors.background,
        elevation: selected ? 1 : 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: selected ? AppColors.primary : AppColors.primaryDark,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: selected ? null : () => onChanged(mode),
          child: SizedBox(
            height: 41,
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  mode.label,
                  style: AppTextStyles.title.copyWith(
                    fontWeight: FontWeight.w700,
                    color: selected ? AppColors.background : AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
