import 'menu_item.dart';

/// Argumen rute detail menu. [promoPrice] terisi bila dibuka dari promo.
class MenuDetailArgs {
  const MenuDetailArgs({required this.item, this.promoPrice});

  final MenuItem item;
  final int? promoPrice;

  int get unitPrice => promoPrice ?? item.price;
}
