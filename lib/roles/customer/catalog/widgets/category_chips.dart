import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../models/menu_item.dart';

/// Pilihan kategori menu. Nilai `null` berarti semua menu.
class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final MenuCategory? selected;
  final ValueChanged<MenuCategory?> onSelected;

  static const _items = <(MenuCategory?, String, String)>[
    (null, 'Semua Menu', AppImages.categoryAll),
    (MenuCategory.burger, 'Burger', AppImages.beefchessCombo),
    (MenuCategory.drink, 'Minuman', AppImages.cocaCola),
    (MenuCategory.snack, 'Snack', AppImages.categorySnack),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final (index, (category, label, image)) in _items.indexed) ...[
          if (index > 0) const SizedBox(width: 20),
          Expanded(child: _buildChip(category, label, image)),
        ],
      ],
    );
  }

  Widget _buildChip(MenuCategory? category, String label, String image) {
    final active = category == selected;
    return Semantics(
      button: true,
      selected: active,
      child: Material(
        color: active ? AppColors.primary : AppColors.background,
        elevation: 1.5,
        shadowColor: Colors.black38,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: active ? AppColors.primary : AppColors.border,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => onSelected(category),
          child: SizedBox(
            height: 82,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(4, 8, 4, 4),
              child: Column(
                children: [
                  Image.asset(image, height: 30, width: 44),
                  Expanded(
                    child: Center(
                      child: Text(
                        label,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodySmall.copyWith(
                          fontWeight: FontWeight.w500,
                          height: 1.3,
                          color: active ? Colors.white : AppColors.text,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
