import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'app_icon.dart';

enum AppButtonVariant { primary, outlined, white, danger }

/// Tombol pil SiBurgi.
///
/// [raised] menambahkan tepi bawah yang lebih gelap (efek 3D) seperti pada
/// tombol utama di desain.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.raised = false,
    this.expand = true,
    this.height = 46,
    this.fontSize = 16,
    this.leadingIcon,
    this.trailingIcon,
    this.padding = const EdgeInsets.symmetric(horizontal: 20),
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool raised;
  final bool expand;
  final double height;
  final double fontSize;
  final String? leadingIcon;
  final String? trailingIcon;
  final EdgeInsets padding;

  static const _edge = 4.0;

  @override
  Widget build(BuildContext context) {
    final (background, foreground, border) = switch (variant) {
      AppButtonVariant.primary => (AppColors.primary, Colors.white, null),
      AppButtonVariant.outlined => (
        AppColors.background,
        AppColors.primary,
        AppColors.primaryDark,
      ),
      AppButtonVariant.white => (Colors.white, AppColors.text, null),
      AppButtonVariant.danger => (AppColors.danger, Colors.white, null),
    };
    final radius = BorderRadius.circular(height / 2);

    return Semantics(
      button: true,
      child: SizedBox(
        width: expand ? double.infinity : null,
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: raised ? AppColors.primaryDark : background,
            borderRadius: radius,
            boxShadow: const [
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.only(bottom: raised ? _edge : 0),
            child: Material(
              color: background,
              shape: RoundedRectangleBorder(
                borderRadius: radius,
                side: border == null
                    ? BorderSide.none
                    : BorderSide(color: border, width: 1.2),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onPressed,
                child: Padding(
                  padding: padding,
                  child: Row(
                    mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (leadingIcon != null) ...[
                        AppIcon(
                          leadingIcon!,
                          size: fontSize + 6,
                          color: foreground,
                        ),
                        const SizedBox(width: 6),
                      ],
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            label,
                            maxLines: 1,
                            style: AppTextStyles.subtitle.copyWith(
                              fontSize: fontSize,
                              color: foreground,
                            ),
                          ),
                        ),
                      ),
                      if (trailingIcon != null) ...[
                        const SizedBox(width: 10),
                        AppIcon(trailingIcon!, size: 16, color: foreground),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
