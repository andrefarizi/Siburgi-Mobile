import '../../../../core/constants/app_assets.dart';
import '../models/menu_item.dart';

/// Data contoh menu. Ganti dengan data dari API saat backend tersedia.
abstract final class MenuData {
  static const chessBurger = MenuItem(
    id: 'chess-burger',
    name: 'Chess Burger',
    tagline: 'burger keju nikmat bikin lumer dimulut',
    description:
        'Burger klasik dengan daging sapi juicy, keju leleh yang creamy, dan '
        'roti lembut yang hangat. Perpaduan rasa gurih dan lezat yang pas '
        'untuk menemani waktu makanmu.',
    price: 24000,
    rating: 4.9,
    category: MenuCategory.burger,
    image: AppImages.chessBurger,
  );

  static const veganBurger = MenuItem(
    id: 'vegan-burger',
    name: 'Vegan Burger',
    tagline: 'burger favoritnya para Vegan',
    description:
        'Burger sehat dengan patty nabati pilihan, sayuran segar, dan roti '
        'lembut. Lezat, ringan, dan tetap penuh rasa tanpa daging.',
    price: 16000,
    rating: 4.2,
    category: MenuCategory.burger,
    image: AppImages.veganBurger,
  );

  static const beefchessCombo = MenuItem(
    id: 'beefchess-combo',
    name: 'Beefchess Combo',
    tagline: 'Perpaduan daging dan keju di satu burger',
    description:
        'Burger daging sapi juicy dengan keju leleh, disajikan lengkap '
        'bersama kentang goreng renyah dan minuman segar.',
    price: 21000,
    rating: 4.9,
    category: MenuCategory.burger,
    image: AppImages.beefchessCombo,
  );

  static const chickenBurger = MenuItem(
    id: 'chicken-burger',
    name: 'Chicken Burger',
    tagline: 'Burger dengan daging ayam pilihan',
    description:
        'Burger ayam crispy yang renyah di luar dan juicy di dalam, dipadukan '
        'dengan sayuran segar dan saus spesial.',
    price: 18000,
    rating: 4.2,
    category: MenuCategory.burger,
    image: AppImages.chickenBurger,
  );

  static const cocaCola = MenuItem(
    id: 'coca-cola',
    name: 'Coca Cola',
    tagline: 'Soda Cola Nikmat buat haus hilang',
    description:
        'Minuman soda dingin dengan rasa segar dan gelembung khas yang pas '
        'menemani burger favoritmu.',
    price: 10000,
    rating: 3.4,
    category: MenuCategory.drink,
    image: AppImages.cocaCola,
  );

  static const pepsi = MenuItem(
    id: 'pepsi',
    name: 'Pepsi',
    tagline: 'Nikmatnya soda pepsi di hari panas',
    description:
        'Soda cola dingin dengan rasa menyegarkan dan sensasi ringan yang '
        'cocok untuk setiap gigitan burger.',
    price: 10000,
    rating: 4.2,
    category: MenuCategory.drink,
    image: AppImages.pepsi,
  );

  static const kentangGoreng = MenuItem(
    id: 'kentang-goreng',
    name: 'Kentang Goreng',
    tagline: 'Renyahnya kentang dengan saus pilihan',
    description:
        'Kentang goreng renyah di luar dan lembut di dalam. Cocok sebagai '
        'pelengkap burger favoritmu.',
    price: 15000,
    rating: 3.4,
    category: MenuCategory.snack,
    image: AppImages.kentangGoreng,
  );

  static const nugget = MenuItem(
    id: 'nugget',
    name: 'Nugget',
    tagline: 'Nugget bikin harimu lebih ceria',
    description:
        'Nugget ayam goreng keemasan yang renyah dan gurih. Pas untuk camilan '
        'atau teman makan.',
    price: 10000,
    rating: 4.2,
    category: MenuCategory.snack,
    image: AppImages.nugget,
  );

  static const all = [
    chessBurger,
    veganBurger,
    beefchessCombo,
    chickenBurger,
    cocaCola,
    pepsi,
    kentangGoreng,
    nugget,
  ];

  static List<MenuItem> byCategory(MenuCategory? category) => category == null
      ? all
      : [
          for (final item in all)
            if (item.category == category) item,
        ];
}
