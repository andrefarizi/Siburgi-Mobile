import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'app_button.dart';

/// Menampilkan kartu popup selebar layar dengan animasi muncul dari bawah.
Future<T?> showAppPopup<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  bool dismissible = true,
}) {
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: dismissible,
    barrierLabel: 'Tutup',
    barrierColor: Colors.black.withValues(alpha: 0.6),
    transitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (context, _, _) => SafeArea(
      child: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Material(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(34),
              clipBehavior: Clip.antiAlias,
              child: SizedBox(
                width: double.infinity,
                child: Builder(builder: builder),
              ),
            ),
          ),
        ),
      ),
    ),
    transitionBuilder: (context, animation, _, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween(
            begin: const Offset(0, 0.12),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

/// Popup maskot Burgi. Mengembalikan `true` bila tombol utama ditekan.
Future<bool> showBurgiPopup(
  BuildContext context, {
  required String image,
  required String title,
  required String message,
  String confirmLabel = 'Lanjutkan',
  String? cancelLabel,
}) async {
  final result = await showAppPopup<bool>(
    context,
    dismissible: cancelLabel != null,
    builder: (context) => PopScope(
      canPop: cancelLabel != null,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(image, height: 128),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.title,
            ),
            const SizedBox(height: 10),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13),
              child: AppButton(
                label: confirmLabel,
                onPressed: () => Navigator.of(context).pop(true),
              ),
            ),
            if (cancelLabel != null) ...[
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 13),
                child: AppButton(
                  label: cancelLabel,
                  variant: AppButtonVariant.outlined,
                  onPressed: () => Navigator.of(context).pop(false),
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  );
  return result ?? false;
}
