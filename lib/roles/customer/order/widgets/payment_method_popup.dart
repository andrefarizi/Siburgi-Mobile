import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_checkbox.dart';
import '../../../../shared/widgets/app_popup.dart';
import '../../../../shared/widgets/popup_header.dart';
import '../models/payment_method.dart';

/// Popup "Pilih Metode Pembayaran Anda". Bernilai `null` bila ditutup.
Future<PaymentMethod?> showPaymentMethodPicker(BuildContext context) =>
    showAppPopup<PaymentMethod>(
      context,
      builder: (_) => const _PaymentMethodPicker(),
    );

class _PaymentMethodPicker extends StatefulWidget {
  const _PaymentMethodPicker();

  @override
  State<_PaymentMethodPicker> createState() => _PaymentMethodPickerState();
}

class _PaymentMethodPickerState extends State<_PaymentMethodPicker> {
  PaymentMethod _selected = PaymentMethod.qris;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 26),
      child: Column(
        children: [
          const PopupHeader(title: 'Pilih Metode Pembayaran Anda'),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                for (final method in PaymentMethod.values) ...[
                  _buildOption(method),
                  const SizedBox(height: 12),
                ],
                const SizedBox(height: 72),
                AppButton(
                  label: 'Konfirmasi',
                  onPressed: () => Navigator.of(context).pop(_selected),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(PaymentMethod method) {
    final selected = method == _selected;
    return Semantics(
      checked: selected,
      child: Material(
        color: AppColors.background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.primary, width: 1.6),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => setState(() => _selected = method),
          child: SizedBox(
            height: 67,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Row(
                children: [
                  AppCheckbox(value: selected, size: 22),
                  const SizedBox(width: 16),
                  SizedBox(
                    width: 50,
                    height: 48,
                    child: Center(child: Image.asset(method.logo, width: 48)),
                  ),
                  Expanded(
                    child: Text(
                      method.label,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.title,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
