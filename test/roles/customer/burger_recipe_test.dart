import 'package:flutter_test/flutter_test.dart';
import 'package:siburgi/roles/customer/racik/data/ingredient_data.dart';
import 'package:siburgi/roles/customer/racik/models/burger_recipe.dart';

void main() {
  test('racikan awal berisi roti tawar', () {
    final recipe = BurgerRecipe.initial();
    expect(recipe.contains(IngredientData.rotiTawar), isTrue);
    expect(recipe.total, 5000);
  });

  test('roti hanya bisa diganti, tidak bisa dilepas', () {
    final same = BurgerRecipe.initial().toggle(IngredientData.rotiTawar);
    expect(same.contains(IngredientData.rotiTawar), isTrue);

    final changed = same.toggle(IngredientData.pretzel);
    expect(changed.contains(IngredientData.rotiTawar), isFalse);
    expect(changed.contains(IngredientData.pretzel), isTrue);
    expect(changed.total, 5000);
  });

  test('topping boleh lebih dari satu, patty hanya satu', () {
    final recipe = BurgerRecipe.initial()
        .toggle(IngredientData.dagingSapi)
        .toggle(IngredientData.dagingAyam)
        .toggle(IngredientData.keju)
        .toggle(IngredientData.tomat);
    expect(recipe.contains(IngredientData.dagingSapi), isFalse);
    expect(recipe.total, 5000 + 10000 + 7000 + 3000);
    expect(recipe.toDraft().total, recipe.total);
    expect(recipe.toDraft().sections.map((section) => section.title), [
      'Roti',
      'Patty',
      'Topping',
    ]);
  });
}
