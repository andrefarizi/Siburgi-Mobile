import 'package:flutter/material.dart';

import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/onboarding/screens/onboarding_screen.dart';
import '../../features/splash/screens/splash_screen.dart';
import '../../roles/customer/address/screens/add_address_screen.dart';
import '../../roles/customer/address/screens/address_list_screen.dart';
import '../../roles/customer/catalog/models/menu_detail_args.dart';
import '../../roles/customer/catalog/screens/menu_detail_screen.dart';
import '../../roles/customer/notification/screens/notification_screen.dart';
import '../../roles/customer/order/screens/order_detail_screen.dart';
import '../../roles/customer/profile/screens/personal_info_screen.dart';
import '../../roles/customer/racik/screens/racik_burger_screen.dart';
import '../../roles/customer/shell/customer_shell.dart';
import '../../roles/customer/tracking/screens/order_tracking_screen.dart';
import 'app_routes.dart';

abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final arguments = settings.arguments;
    final Widget screen = switch (settings.name) {
      AppRoutes.onboarding => const OnboardingScreen(),
      AppRoutes.login => const LoginScreen(),
      AppRoutes.register => const RegisterScreen(),
      AppRoutes.customerShell => const CustomerShell(),
      AppRoutes.notifications => const NotificationScreen(),
      AppRoutes.menuDetail when arguments is MenuDetailArgs => MenuDetailScreen(
        args: arguments,
      ),
      AppRoutes.racikBurger => const RacikBurgerScreen(),
      AppRoutes.orderDetail when arguments is String => OrderDetailScreen(
        orderId: arguments,
      ),
      AppRoutes.orderTracking => const OrderTrackingScreen(),
      AppRoutes.personalInfo => const PersonalInfoScreen(),
      AppRoutes.addresses => const AddressListScreen(),
      AppRoutes.addAddress => const AddAddressScreen(),
      _ => const SplashScreen(),
    };
    return MaterialPageRoute(settings: settings, builder: (_) => screen);
  }
}
