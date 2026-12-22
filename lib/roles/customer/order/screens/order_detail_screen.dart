import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_popup.dart';
import '../../../../shared/widgets/page_header.dart';
import '../../../../shared/widgets/rating_label.dart';
import '../../state/customer_store.dart';
import '../flows/checkout_flow.dart';
import '../models/order.dart';
import '../models/payment_method.dart';
import '../widgets/order_status_steps.dart';
import '../widgets/status_chip.dart';

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key, required this.orderId});

  final String orderId;

  // TODO: cek status ke API pembayaran. Saat ini selalu dianggap berhasil.
  Future<void> _checkPayment(BuildContext context) async {
    final store = CustomerScope.read(context);
    await showBurgiPopup(
      context,
      image: AppImages.burgiCheer,
      title: 'Pembayaran Berhasil!',
      message:
          'Pembayaran anda berhasil dilakukan pesanan anda akan segera '
          'diproses',
    );
    store.payOrder(orderId);
  }

  Future<void> _cancel(BuildContext context) async {
    final navigator = Navigator.of(context);
    if (await confirmCancelOrder(context, orderId)) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final order = CustomerScope.watch(context).orderById(orderId);
    // Pesanan baru saja dibatalkan, layar ini sedang ditutup.
    if (order == null) return const Scaffold();

    return Scaffold(
      body: Column(
        children: [
          const SafeArea(
            bottom: false,
            child: PageHeader(title: 'Detail Order'),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 20),
              children: [
                _ProductCard(draft: order.draft),
                const SizedBox(height: 14),
                _ReceiptCard(draft: order.draft),
                const SizedBox(height: 14),
                _PaymentCard(order: order),
              ],
            ),
          ),
          _buildStatusBar(context, order),
        ],
      ),
    );
  }

  Widget _buildStatusBar(BuildContext context, Order order) {
    return Container(
      width: double.infinity,
      color: AppColors.paler,
      padding: EdgeInsets.fromLTRB(
        20,
        8,
        20,
        24 + MediaQuery.paddingOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Status Pesanan', style: AppTextStyles.subtitle),
          const SizedBox(height: 10),
          ...switch (order.status) {
            OrderStatus.unpaid => [
              AppButton(
                label: 'Cek Status Pembayaran',
                raised: true,
                height: 60,
                onPressed: () => _checkPayment(context),
              ),
              const SizedBox(height: 16),
              AppButton(
                label: 'Batalkan Pesanan',
                variant: AppButtonVariant.white,
                height: 60,
                onPressed: () => _cancel(context),
              ),
            ],
            OrderStatus.paid => [
              const OrderStatusSteps(current: OrderStep.delivering),
              const SizedBox(height: 16),
              AppButton(
                label: 'Lacak Pesanan',
                raised: true,
                height: 60,
                onPressed: () => Navigator.of(context)
                    .pushNamed(AppRoutes.orderTracking, arguments: order.id),
              ),
            ],
            OrderStatus.done => [
              const OrderStatusSteps(current: OrderStep.finished),
              const SizedBox(height: 16),
              AppButton(
                label: 'Pesanan Selesai',
                variant: AppButtonVariant.white,
                height: 60,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          },
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primaryLight),
      ),
      child: child,
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.draft});

  final OrderDraft draft;

  @override
  Widget build(BuildContext context) {
    final rating = draft.rating;
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: SizedBox(
              height: draft.isCustom ? 175 : 238,
              child: Image.asset(draft.image, fit: BoxFit.contain),
            ),
          ),
          const SizedBox(height: 18),
          Text(draft.detailTitle, style: AppTextStyles.heading),
          if (rating != null) ...[
            const Text('Penilaian', style: AppTextStyles.caption),
            const SizedBox(height: 4),
            RatingLabel(
              rating: rating,
              iconSize: 24,
              gap: 10,
              style: AppTextStyles.subtitle,
            ),
          ],
        ],
      ),
    );
  }
}

class _ReceiptCard extends StatelessWidget {
  const _ReceiptCard({required this.draft});

  final OrderDraft draft;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Rincian Pesanan',
            style: AppTextStyles.title.copyWith(color: AppColors.primary),
          ),
          for (final section in draft.sections) ...[
            if (section.title != null)
              Padding(
                padding: const EdgeInsets.only(top: 14),
                child: Text(
                  '${section.title} :',
                  style: AppTextStyles.subtitle,
                ),
              ),
            for (final line in section.lines)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(line.label, style: AppTextStyles.bodySmall),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      formatRupiah(line.price),
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
          ],
          const SizedBox(height: 34),
          Row(
            children: [
              const Expanded(
                child: Text('Total Harga', style: AppTextStyles.subtitle),
              ),
              Text(
                formatRupiah(draft.total),
                style: AppTextStyles.title.copyWith(color: AppColors.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PaymentCard extends StatelessWidget {
  const _PaymentCard({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final method = order.paymentMethod;
    final showQr =
        order.status == OrderStatus.unpaid && method == PaymentMethod.qris;
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pembayaran',
            style: AppTextStyles.title.copyWith(color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              SizedBox(
                width: 42,
                height: 40,
                child: Center(child: Image.asset(method.logo)),
              ),
              const SizedBox(width: 30),
              Expanded(
                child: Text(method.label, style: AppTextStyles.subtitle),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Status', style: AppTextStyles.subtitle),
              StatusChip(status: order.status),
            ],
          ),
          if (showQr) ...[
            const SizedBox(height: 28),
            AspectRatio(
              aspectRatio: 1,
              child: Container(
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.primaryDark, width: 1.6),
                ),
                child: SvgPicture.asset(AppIllustrations.qrDummy),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
