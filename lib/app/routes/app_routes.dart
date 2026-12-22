/// Nama semua rute aplikasi.
abstract final class AppRoutes {
  // Umum
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';

  // Pelanggan
  static const customerShell = '/customer';
  static const notifications = '/customer/notifications';
  static const menuDetail = '/customer/menu-detail';
  static const racikBurger = '/customer/racik-burger';
  static const orderDetail = '/customer/order-detail';
  static const orderTracking = '/customer/order-tracking';
  static const personalInfo = '/customer/personal-info';
  static const addresses = '/customer/addresses';
  static const addAddress = '/customer/addresses/add';
}
