import 'package:flutter/material.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_colors.dart';
import 'app_icon.dart';

/// Tombol kembali berbentuk lingkaran.
class CircleBackButton extends StatelessWidget {
  const CircleBackButton({super.key, this.onPressed, this.size = 40});

  final VoidCallback? onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Kembali',
      child: Material(
        color: AppColors.background,
        elevation: 2,
        shadowColor: Colors.black54,
        shape: const CircleBorder(
          side: BorderSide(color: AppColors.pale, width: 1.2),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed ?? () => Navigator.of(context).maybePop(),
          child: SizedBox.square(
            dimension: size,
            child: Center(
              child: RotatedBox(
                quarterTurns: 2,
                child: AppIcon(
                  AppIcons.chevronRight,
                  size: size * 0.42,
                  color: AppColors.primaryDark,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
