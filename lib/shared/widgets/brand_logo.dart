import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Logo SiBurgi: ikon burger dan tulisan.
class BrandLogo extends StatelessWidget {
  const BrandLogo({
    super.key,
    this.iconSize = 34,
    this.textColor = AppColors.primaryLight,
  });

  final double iconSize;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(AppIllustrations.logoMark, height: iconSize),
        SizedBox(width: iconSize * 0.24),
        Text(
          'SiBurgi',
          style: TextStyle(
            fontFamily: AppTextStyles.logoFamily,
            fontSize: iconSize * 0.6,
            fontWeight: FontWeight.w700,
            height: 1.2,
            color: textColor,
          ),
        ),
      ],
    );
  }
}
