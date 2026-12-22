import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class OnboardingDots extends StatelessWidget {
  const OnboardingDots({super.key, required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 12,
            height: 12,
            margin: const EdgeInsets.only(right: 11),
            decoration: BoxDecoration(
              color: i == index ? AppColors.primary : AppColors.pale,
              shape: BoxShape.circle,
            ),
          ),
      ],
    );
  }
}
