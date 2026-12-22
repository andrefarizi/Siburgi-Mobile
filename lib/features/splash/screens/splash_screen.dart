import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// Animasi pembuka: bagian burger jatuh satu per satu menjadi logo, lalu
/// latar berubah hijau dan nama aplikasi muncul.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  static const _logoWidth = 108.0;
  static const _logoHeight = _logoWidth * 137 / 133;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3000),
  );

  late final Animation<double> _bunBottom = _interval(0, 0.12, Curves.easeOut);
  late final Animation<double> _patty = _interval(0.12, 0.34);
  late final Animation<double> _bunTop = _interval(0.3, 0.52);
  late final Animation<double> _face = _interval(0.5, 0.62, Curves.easeOutBack);
  late final Animation<double> _green = _interval(0.62, 0.72, Curves.easeInOut);
  late final Animation<double> _text = _interval(
    0.68,
    0.84,
    Curves.easeOutCubic,
  );

  Animation<double> _interval(
    double begin,
    double end, [
    Curve curve = Curves.bounceOut,
  ]) => CurvedAnimation(
    parent: _controller,
    curve: Interval(begin, end, curve: curve),
  );

  @override
  void initState() {
    super.initState();
    _controller.forward().whenComplete(() {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _part(String asset, {double dy = 0, double opacity = 1}) =>
      Transform.translate(
        offset: Offset(0, dy),
        child: Opacity(
          opacity: opacity.clamp(0, 1),
          child: SvgPicture.asset(asset, width: _logoWidth),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final fall = MediaQuery.sizeOf(context).height * 0.6;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: _green.value > 0.5
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        child: Scaffold(
          backgroundColor: Color.lerp(
            AppColors.background,
            AppColors.primary,
            _green.value,
          ),
          body: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: _logoWidth,
                  height: _logoHeight,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      _part(
                        AppIllustrations.logoFace,
                        dy: -20 * (1 - _face.value),
                        opacity: _face.value,
                      ),
                      _part(
                        AppIllustrations.logoBunBottom,
                        opacity: _bunBottom.value,
                      ),
                      _part(
                        AppIllustrations.logoPatty,
                        dy: -fall * (1 - _patty.value),
                      ),
                      _part(
                        AppIllustrations.logoBunTop,
                        dy: -fall * (1 - _bunTop.value),
                      ),
                    ],
                  ),
                ),
                ClipRect(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    widthFactor: _text.value,
                    child: Opacity(
                      opacity: _text.value,
                      child: const Padding(
                        padding: EdgeInsets.only(left: 12),
                        child: Text(
                          'SiBurgi',
                          style: TextStyle(
                            fontFamily: AppTextStyles.logoFamily,
                            fontSize: 50,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
