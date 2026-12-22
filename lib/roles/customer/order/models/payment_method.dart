import '../../../../core/constants/app_assets.dart';

enum PaymentMethod {
  qris('QRIS', AppImages.qris),
  gopay('Gopay', AppImages.gopay),
  dana('Dana', AppImages.dana),
  bank('Transfer Bank', AppImages.bank);

  const PaymentMethod(this.label, this.logo);

  final String label;
  final String logo;
}
