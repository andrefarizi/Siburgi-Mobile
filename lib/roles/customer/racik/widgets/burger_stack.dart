import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_assets.dart';
import '../data/ingredient_data.dart';
import '../models/burger_recipe.dart';
import '../models/ingredient.dart';

/// Tumpukan burger yang berubah mengikuti bahan yang dipilih.
class BurgerStack extends StatelessWidget {
  const BurgerStack({super.key, required this.recipe});

  final BurgerRecipe recipe;

  static const _width = 192.0;
  static const _height = 376.0;

  // Posisi (x, y, lebar) tiap lapisan pada kanvas 192x376, dari bawah ke atas.
  static const _bottomBun = (13.0, 268.0, 165.0);
  static const _patty = (17.0, 226.0, 162.0);
  static const _toppings = [
    (IngredientData.irisanDaging, 2.0, 229.0, 188.0),
    (IngredientData.keju, 11.0, 212.0, 170.0),
    (IngredientData.acar, 3.0, 188.0, 183.0),
    (IngredientData.selada, 11.0, 142.0, 178.0),
    (IngredientData.tomat, 18.0, 103.0, 166.0),
  ];
  static const _topBun = (10.0, 3.0, 169.0);

  /// Warna pengali agar tiap jenis roti dan patty terlihat berbeda.
  Color? _tint(Ingredient? ingredient) => switch (ingredient) {
    IngredientData.pretzel => const Color(0xFFD39A6A),
    IngredientData.rotiGandum => const Color(0xFFC2A183),
    IngredientData.pattyVegan => const Color(0xFFFFC08A),
    IngredientData.dagingAyam => const Color(0xFFFFE0A0),
    _ => null,
  };

  @override
  Widget build(BuildContext context) {
    final breadTint = _tint(recipe.firstOf(IngredientGroup.bread));
    final patty = recipe.firstOf(IngredientGroup.patty);
    return FittedBox(
      fit: BoxFit.contain,
      alignment: Alignment.bottomCenter,
      child: SizedBox(
        width: _width,
        height: _height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            _layer(
              _bottomBun,
              Image.asset(AppImages.stack('bun_bottom')),
              tint: breadTint,
            ),
            _layer(
              _patty,
              Image.asset(AppImages.stack('patty')),
              visible: patty != null,
              tint: _tint(patty),
            ),
            for (final (ingredient, x, y, width) in _toppings)
              _layer(
                (x, y, width),
                ingredient == IngredientData.keju
                    ? SvgPicture.asset(AppIllustrations.cheeseSlice)
                    : Image.asset(AppImages.stack(ingredient.id)),
                visible: recipe.contains(ingredient),
              ),
            _layer(
              _topBun,
              Image.asset(AppImages.stack('bun_top')),
              tint: breadTint,
            ),
          ],
        ),
      ),
    );
  }

  Widget _layer(
    (double, double, double) frame,
    Widget child, {
    bool visible = true,
    Color? tint,
  }) {
    final (x, y, width) = frame;
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutBack,
      left: x,
      top: visible ? y : y - 40,
      width: width,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: visible ? 1 : 0,
        child: tint == null
            ? child
            : ColorFiltered(
                colorFilter: ColorFilter.mode(tint, BlendMode.modulate),
                child: child,
              ),
      ),
    );
  }
}
