import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../models/ingredient.dart';

class IngredientGroupTabs extends StatelessWidget {
  const IngredientGroupTabs({
    super.key,
    required this.current,
    required this.onChanged,
  });

  final IngredientGroup current;
  final ValueChanged<IngredientGroup> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        spacing: 12,
        children: [
          for (final group in IngredientGroup.values) _buildTab(group),
        ],
      ),
    );
  }

  Widget _buildTab(IngredientGroup group) {
    final selected = group == current;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.primary : AppColors.background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: AppColors.primary),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => onChanged(group),
          child: SizedBox(
            width: 95,
            height: 40,
            child: Center(
              child: Text(
                group.label,
                style: AppTextStyles.subtitle.copyWith(
                  color: selected ? AppColors.background : AppColors.primary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
