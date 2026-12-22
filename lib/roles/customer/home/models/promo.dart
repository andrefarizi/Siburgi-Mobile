import '../../catalog/models/menu_item.dart';

class Promo {
  const Promo({
    required this.item,
    required this.promoPrice,
    required this.timeLeft,
  });

  final MenuItem item;
  final int promoPrice;
  final String timeLeft;
}
