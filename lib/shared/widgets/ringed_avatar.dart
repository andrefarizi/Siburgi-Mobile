import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Foto bulat dengan cincin kuning.
class RingedAvatar extends StatelessWidget {
  const RingedAvatar({super.key, required this.image, required this.size});

  final String image;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2),
      decoration: const BoxDecoration(
        color: AppColors.yellow,
        shape: BoxShape.circle,
      ),
      child: ClipOval(child: Image.asset(image, fit: BoxFit.cover)),
    );
  }
}
