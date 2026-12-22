import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../shared/widgets/rating_label.dart';
import '../models/menu_item.dart';

class MenuCard extends StatelessWidget {
  const MenuCard({super.key, required this.item, required this.onTap});

  final MenuItem item;
  final VoidCallback onTap;

  /// Tinggi kartu tetap supaya semua kartu di grid sejajar.
  static const height = 204.0;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      elevation: 2,
      shadowColor: Colors.black38,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(9, 18, 9, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Center(
                      child: Image.asset(item.image, fit: BoxFit.contain),
                    ),
                  ),
                  const SizedBox(height: 6),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(item.name, style: AppTextStyles.subtitle),
                  ),
                  Text(
                    item.tagline,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.caption,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    formatRupiah(item.price),
                    style: AppTextStyles.subtitle.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 10,
              right: 9,
              child: RatingLabel(rating: item.rating),
            ),
          ],
        ),
      ),
    );
  }
}
