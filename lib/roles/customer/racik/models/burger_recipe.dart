import '../../../../core/constants/app_assets.dart';
import '../../order/models/order.dart';
import '../data/ingredient_data.dart';
import 'ingredient.dart';

/// Racikan burger yang sedang disusun pengguna.
class BurgerRecipe {
  const BurgerRecipe._(this._selected);

  /// Racikan awal: hanya roti tawar.
  factory BurgerRecipe.initial() =>
      const BurgerRecipe._([IngredientData.rotiTawar]);

  final List<Ingredient> _selected;

  bool contains(Ingredient ingredient) => _selected.contains(ingredient);

  Ingredient? firstOf(IngredientGroup group) {
    for (final ingredient in _selected) {
      if (ingredient.group == group) return ingredient;
    }
    return null;
  }

  int get total => _selected.fold(0, (sum, item) => sum + item.price);

  /// Memilih atau melepas bahan. Roti wajib ada, jadi hanya bisa diganti.
  BurgerRecipe toggle(Ingredient ingredient) {
    if (contains(ingredient)) {
      if (ingredient.group == IngredientGroup.bread) return this;
      return BurgerRecipe._([
        for (final item in _selected)
          if (item != ingredient) item,
      ]);
    }
    return BurgerRecipe._([
      for (final item in _selected)
        if (ingredient.group.multiple || item.group != ingredient.group) item,
      ingredient,
    ]);
  }

  OrderDraft toDraft() => OrderDraft(
    category: 'Kostumisasi',
    title: 'Kostumisasi Burger',
    detailTitle: 'Burger Kostumisasi',
    image: AppImages.paperBagBurger,
    sections: [
      for (final group in IngredientGroup.values)
        if (firstOf(group) != null)
          OrderSection(
            title: group.label,
            lines: [
              for (final item in IngredientData.byGroup(group))
                if (contains(item)) OrderLine(item.name, item.price),
            ],
          ),
    ],
  );
}
