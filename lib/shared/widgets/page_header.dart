import 'package:flutter/material.dart';

import '../../core/theme/app_text_styles.dart';
import 'circle_back_button.dart';

/// Header halaman: tombol kembali dan judul.
class PageHeader extends StatelessWidget {
  const PageHeader({super.key, required this.title, this.onBack});

  final String title;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
      child: Row(
        children: [
          CircleBackButton(onPressed: onBack),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.heading,
            ),
          ),
        ],
      ),
    );
  }
}
