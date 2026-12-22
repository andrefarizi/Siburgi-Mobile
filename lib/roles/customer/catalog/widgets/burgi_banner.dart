import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/ringed_avatar.dart';

/// Avatar Burgi dengan gelembung pesan di sebelahnya.
class BurgiBanner extends StatelessWidget {
  const BurgiBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 62,
      child: Stack(
        children: [
          Positioned(
            left: 20,
            right: 0,
            bottom: 0,
            height: 45,
            child: Container(
              padding: const EdgeInsets.only(left: 52, right: 12),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.primary),
              ),
              child: Text(
                message,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodySmall,
              ),
            ),
          ),
          const RingedAvatar(image: AppImages.avatarBurgi, size: 62),
        ],
      ),
    );
  }
}
