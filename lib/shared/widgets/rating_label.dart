import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'app_icon.dart';

/// Bintang kuning diikuti nilai rating.
class RatingLabel extends StatelessWidget {
  const RatingLabel({
    super.key,
    required this.rating,
    this.iconSize = 14,
    this.style,
    this.gap = 3,
  });

  final double rating;
  final double iconSize;
  final TextStyle? style;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIcon(AppIcons.star, size: iconSize, color: AppColors.star),
        SizedBox(width: gap),
        Text(
          rating.toStringAsFixed(1),
          style: style ?? AppTextStyles.bodySmall,
        ),
      ],
    );
  }
}
