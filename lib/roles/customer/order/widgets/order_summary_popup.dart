import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_popup.dart';
import '../models/order.dart';

/// Popup "Detail Pesanan Anda". Mengembalikan `true` bila dilanjutkan.
Future<bool> showOrderSummary(BuildContext context, OrderDraft draft) async =>
    await showAppPopup<bool>(
      context,
      builder: (_) => _OrderSummary(draft: draft),
    ) ??
    false;

class _OrderSummary extends StatelessWidget {
  const _OrderSummary({required this.draft});

  final OrderDraft draft;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(33, 24, 33, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'Detail Pesanan Anda',
              style: AppTextStyles.title.copyWith(
                fontSize: 20,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Rincian Pesanan',
            style: draft.isCustom
                ? AppTextStyles.title
                : AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          for (final section in draft.sections) ...[
            if (section.title != null)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  '${section.title} :',
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            for (final line in section.lines) _buildLine(line),
          ],
          const SizedBox(height: 12),
          const Divider(color: AppColors.primary, height: 1),
          const SizedBox(height: 28),
          Row(
            children: [
              const Expanded(
                child: Text('Total Harga', style: AppTextStyles.title),
              ),
              Text(formatRupiah(draft.total), style: AppTextStyles.title),
            ],
          ),
          const SizedBox(height: 32),
          AppButton(
            label: 'Lanjutkan',
            onPressed: () => Navigator.of(context).pop(true),
          ),
          const SizedBox(height: 10),
          AppButton(
            label: 'Batal',
            variant: AppButtonVariant.outlined,
            onPressed: () => Navigator.of(context).pop(false),
          ),
        ],
      ),
    );
  }

  Widget _buildLine(OrderLine line) {
    final label = switch (line.type) {
      OrderLineType.item => line.label,
      OrderLineType.addon => '+ ${line.label}',
      OrderLineType.delivery => 'Estimasi Biaya antar',
    };
    return Padding(
      padding: EdgeInsets.symmetric(vertical: draft.isCustom ? 3 : 7),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w300),
            ),
          ),
          const SizedBox(width: 12),
          Text(formatRupiah(line.price), style: AppTextStyles.body),
        ],
      ),
    );
  }
}
