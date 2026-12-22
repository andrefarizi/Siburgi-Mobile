import 'menu_item.dart';

/// Pilihan ukuran. Setiap kenaikan ukuran menambah [stepPrice].
class MenuSize {
  const MenuSize(this.label, this.step);

  static const stepPrice = 1000;

  static const _burger = [
    MenuSize('Kecil', 0),
    MenuSize('Sedang', 1),
    MenuSize('Besar', 2),
  ];
  static const _drink = [MenuSize('Kecil', 0), MenuSize('Jumbo', 1)];

  final String label;
  final int step;

  int get extraPrice => step * stepPrice;

  static List<MenuSize> forCategory(MenuCategory category) =>
      switch (category) {
        MenuCategory.burger => _burger,
        MenuCategory.drink => _drink,
        MenuCategory.snack => const [],
      };
}
