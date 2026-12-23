import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/app_theme.dart';
import '../roles/customer/state/customer_store.dart';
import 'routes/app_router.dart';
import 'routes/app_routes.dart';

class SiBurgiApp extends StatefulWidget {
  const SiBurgiApp({super.key, this.initialRoute = AppRoutes.splash});

  final String initialRoute;

  @override
  State<SiBurgiApp> createState() => _SiBurgiAppState();
}

class _SiBurgiAppState extends State<SiBurgiApp> {
  final _customerStore = CustomerStore();

  @override
  void dispose() {
    _customerStore.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomerScope(
      store: _customerStore,
      child: MaterialApp(
        title: 'SiBurgi',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        initialRoute: widget.initialRoute,
        onGenerateRoute: AppRouter.onGenerateRoute,
        onGenerateInitialRoutes: (name) => [
          AppRouter.onGenerateRoute(RouteSettings(name: name)),
        ],
        // Ikon status bar gelap karena hampir semua layar berlatar terang.
        builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.dark,
          child: _PhoneFrame(child: child!),
        ),
      ),
    );
  }
}

/// Membatasi lebar tampilan di tablet, desktop, dan web.
class _PhoneFrame extends StatelessWidget {
  const _PhoneFrame({required this.child});

  final Widget child;

  static const _maxWidth = 480.0;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    if (media.size.width <= _maxWidth) return child;
    return ColoredBox(
      color: Colors.black12,
      child: Center(
        child: SizedBox(
          width: _maxWidth,
          child: MediaQuery(
            data: media.copyWith(size: Size(_maxWidth, media.size.height)),
            child: ClipRect(child: child),
          ),
        ),
      ),
    );
  }
}
