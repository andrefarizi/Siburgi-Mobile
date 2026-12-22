import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../models/burgi_mood.dart';

/// Latar restoran dengan maskot Burgi yang bisa ditekan.
class BurgiStage extends StatefulWidget {
  const BurgiStage({super.key});

  /// Titik mulai lembar promo relatif terhadap lebar layar.
  static const sheetTopRatio = 868 / 690;

  @override
  State<BurgiStage> createState() => _BurgiStageState();
}

class _BurgiStageState extends State<BurgiStage> {
  BurgiMood _mood = BurgiMood.idle;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 690 / 932,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final unit = constraints.maxWidth / 690;
          return Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppImages.bgRestaurant, fit: BoxFit.cover),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: _mood.top * unit,
                height: _mood.height * unit,
                child: Center(
                  child: Semantics(
                    button: true,
                    label: 'Interaksi dengan Burgi',
                    child: GestureDetector(
                      onTap: () => setState(() => _mood = _mood.next),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        switchInCurve: Curves.easeOutBack,
                        transitionBuilder: (child, animation) => FadeTransition(
                          opacity: animation,
                          child: ScaleTransition(
                            alignment: Alignment.bottomCenter,
                            scale: Tween(
                              begin: 0.94,
                              end: 1.0,
                            ).animate(animation),
                            child: child,
                          ),
                        ),
                        child: Image.asset(
                          _mood.image,
                          key: ValueKey(_mood),
                          height: _mood.height * unit,
                          gaplessPlayback: true,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                top: 312 * unit,
                height: 76 * unit,
                child: Center(
                  child: _SpeechBubble(mood: _mood, unit: unit),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SpeechBubble extends StatelessWidget {
  const _SpeechBubble({required this.mood, required this.unit});

  final BurgiMood mood;
  final double unit;

  @override
  Widget build(BuildContext context) {
    final idle = mood == BurgiMood.idle;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: idle ? 10 : 28, vertical: 8),
      decoration: BoxDecoration(
        color: idle ? AppColors.yellow : Colors.white,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(
          color: idle ? Colors.white : AppColors.primaryDark,
          width: 2,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x40000000),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          mood.message,
          style: AppTextStyles.subtitle.copyWith(
            fontSize: idle ? 16 : 14,
            color: idle ? Colors.white : AppColors.text,
          ),
        ),
      ),
    );
  }
}
