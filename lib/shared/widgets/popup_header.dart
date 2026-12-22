import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'circle_back_button.dart';

/// Judul hijau di tengah dengan tombol kembali, dipakai di popup pilihan.
class PopupHeader extends StatelessWidget {
  const PopupHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleBackButton(size: 44),
        const SizedBox(width: 8),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 9),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.title.copyWith(color: AppColors.primary),
            ),
          ),
        ),
        const SizedBox(width: 52),
      ],
    );
  }
}
