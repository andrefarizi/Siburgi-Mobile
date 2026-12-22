import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../shared/widgets/app_popup.dart';
import '../../shell/customer_tab.dart';
import '../../state/customer_store.dart';
import '../models/order.dart';
import '../models/payment_method.dart';
import '../widgets/order_summary_popup.dart';
import '../widgets/payment_method_popup.dart';

/// Alur pemesanan: rincian → metode pembayaran → berhasil → detail order.
///
/// Tombol kembali di popup pembayaran membuka lagi rincian pesanan.
Future<void> startCheckout(BuildContext context, OrderDraft draft) async {
  final store = CustomerScope.read(context);

  PaymentMethod? method;
  while (method == null) {
    if (!await showOrderSummary(context, draft) || !context.mounted) return;
    method = await showPaymentMethodPicker(context);
    if (!context.mounted) return;
  }

  final order = store.placeOrder(draft, method);
  await showBurgiPopup(
    context,
    image: AppImages.burgiCheer,
    title: 'Pesanan berhasil dibuat',
    message:
        'Pesanan anda akan segera dibuat, segera selesaikan pembayaran '
        'untuk melanjutkan',
  );
  if (!context.mounted) return;

  store.selectTab(CustomerTab.order);
  Navigator.of(context).pushNamedAndRemoveUntil(
    AppRoutes.orderDetail,
    ModalRoute.withName(AppRoutes.customerShell),
    arguments: order.id,
  );
}

/// Menanyakan pembatalan. Mengembalikan `true` bila pesanan dibatalkan.
Future<bool> confirmCancelOrder(BuildContext context, String orderId) async {
  final store = CustomerScope.read(context);
  final confirmed = await showBurgiPopup(
    context,
    image: AppImages.burgiThink,
    title: 'Batalkan Pesanan?',
    message: 'Apakah anda yakin membatalkan pesanan anda?',
    confirmLabel: 'Konfirmasi',
    cancelLabel: 'Kembali',
  );
  if (confirmed) store.cancelOrder(orderId);
  return confirmed;
}
