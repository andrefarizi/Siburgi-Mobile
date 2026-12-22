/// Tahap meracik burger. [multiple] berarti boleh memilih lebih dari satu.
enum IngredientGroup {
  bread('Roti'),
  patty('Patty'),
  topping('Topping', multiple: true),
  sauce('Saus');

  const IngredientGroup(this.label, {this.multiple = false});

  final String label;
  final bool multiple;
}

class Ingredient {
  const Ingredient({
    required this.id,
    required this.name,
    required this.price,
    required this.group,
  });

  /// Sama dengan nama berkas gambar di `assets/images/ingredients`.
  final String id;
  final String name;
  final int price;
  final IngredientGroup group;
}
