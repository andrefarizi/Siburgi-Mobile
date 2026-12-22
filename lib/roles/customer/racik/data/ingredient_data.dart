import '../models/ingredient.dart';

/// Data contoh bahan racikan. Ganti dengan data dari API saat backend tersedia.
abstract final class IngredientData {
  static const rotiTawar = Ingredient(
    id: 'roti_tawar',
    name: 'Roti Tawar',
    price: 5000,
    group: IngredientGroup.bread,
  );
  static const pretzel = Ingredient(
    id: 'pretzel',
    name: 'Pretzel',
    price: 5000,
    group: IngredientGroup.bread,
  );
  static const rotiGandum = Ingredient(
    id: 'roti_gandum',
    name: 'Roti Gandum',
    price: 5000,
    group: IngredientGroup.bread,
  );
  static const dagingSapi = Ingredient(
    id: 'daging_sapi',
    name: 'Daging Sapi',
    price: 10000,
    group: IngredientGroup.patty,
  );
  static const pattyVegan = Ingredient(
    id: 'patty_vegan',
    name: 'Patty Vegan',
    price: 10000,
    group: IngredientGroup.patty,
  );
  static const dagingAyam = Ingredient(
    id: 'daging_ayam',
    name: 'Daging Ayam',
    price: 10000,
    group: IngredientGroup.patty,
  );
  static const irisanDaging = Ingredient(
    id: 'irisan_daging',
    name: 'Irisan Daging',
    price: 7000,
    group: IngredientGroup.topping,
  );
  static const keju = Ingredient(
    id: 'keju',
    name: 'Keju',
    price: 7000,
    group: IngredientGroup.topping,
  );
  static const selada = Ingredient(
    id: 'selada',
    name: 'Selada',
    price: 3000,
    group: IngredientGroup.topping,
  );
  static const tomat = Ingredient(
    id: 'tomat',
    name: 'Tomat',
    price: 3000,
    group: IngredientGroup.topping,
  );
  static const acar = Ingredient(
    id: 'acar',
    name: 'Acar',
    price: 3000,
    group: IngredientGroup.topping,
  );
  static const sausTomat = Ingredient(
    id: 'saus_tomat',
    name: 'Saus Tomat',
    price: 5000,
    group: IngredientGroup.sauce,
  );
  static const sausKeju = Ingredient(
    id: 'saus_keju',
    name: 'Saus Keju',
    price: 5000,
    group: IngredientGroup.sauce,
  );

  static const all = [
    rotiTawar,
    pretzel,
    rotiGandum,
    dagingSapi,
    pattyVegan,
    dagingAyam,
    irisanDaging,
    keju,
    selada,
    tomat,
    acar,
    sausTomat,
    sausKeju,
  ];

  static List<Ingredient> byGroup(IngredientGroup group) => [
    for (final item in all)
      if (item.group == group) item,
  ];
}
