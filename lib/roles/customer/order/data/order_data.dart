import '../../../../core/constants/app_assets.dart';
import '../models/order.dart';
import '../models/payment_method.dart';

/// Data contoh pesanan, mengikuti isi layar Order di Figma.
abstract final class OrderData {
  static const deliveryFee = 3000;

  static const _chessBurger = OrderDraft(
    category: 'Burger',
    title: 'Chess Burger',
    detailTitle: 'Chess Burger',
    image: AppImages.chessBurger,
    rating: 4.9,
    sections: [
      OrderSection(
        lines: [
          OrderLine('1x Chess Burger', 24000),
          OrderLine('Ukuran Besar', 3000, type: OrderLineType.addon),
          OrderLine('Minuman (Coca Cola)', 10000, type: OrderLineType.addon),
          OrderLine(
            'Biaya Pengiriman',
            deliveryFee,
            type: OrderLineType.delivery,
          ),
        ],
      ),
    ],
  );

  static const _customBurger = OrderDraft(
    category: 'Kostumisasi',
    title: 'Kostumisasi Burger',
    detailTitle: 'Burger Kostumisasi',
    image: AppImages.paperBagBurger,
    sections: [
      OrderSection(title: 'Roti', lines: [OrderLine('Roti Tawar', 5000)]),
      OrderSection(title: 'Patty', lines: [OrderLine('Daging Sapi', 10000)]),
      OrderSection(
        title: 'Topping',
        lines: [
          OrderLine('Irisan Daging', 7000),
          OrderLine('Keju', 7000),
          OrderLine('Tomat', 3000),
        ],
      ),
      OrderSection(title: 'Saus', lines: [OrderLine('Saus Tomat', 5000)]),
    ],
  );

  static const initial = [
    Order(
      id: 'order-1',
      draft: _chessBurger,
      paymentMethod: PaymentMethod.qris,
      status: OrderStatus.paid,
    ),
    Order(
      id: 'order-2',
      draft: _chessBurger,
      paymentMethod: PaymentMethod.qris,
      status: OrderStatus.unpaid,
    ),
    Order(
      id: 'order-3',
      draft: _customBurger,
      paymentMethod: PaymentMethod.qris,
      status: OrderStatus.paid,
    ),
    Order(
      id: 'order-4',
      draft: _customBurger,
      paymentMethod: PaymentMethod.qris,
      status: OrderStatus.unpaid,
    ),
    Order(
      id: 'order-5',
      draft: _chessBurger,
      paymentMethod: PaymentMethod.qris,
      status: OrderStatus.done,
    ),
  ];
}
