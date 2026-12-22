import '../../../../core/constants/app_assets.dart';
import '../models/app_notification.dart';

/// Data contoh notifikasi.
const sampleNotifications = [
  AppNotification(
    image: AppIllustrations.burgerFlat,
    title: 'Pesanan Siap dimasak',
    productName: 'CheseBurger',
    messageAfterProduct: 'anda telah selesai dimasak dan akan segera dikirim',
  ),
  AppNotification(
    image: AppImages.paperBag,
    title: 'Pesanan diantar',
    productName: 'CheseBurger',
    messageAfterProduct: 'anda sedang dalam perjalanan ke alamat anda',
  ),
];
