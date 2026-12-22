import 'payment_method.dart';

enum OrderStatus {
  unpaid('belum dibayar'),
  paid('sudah dibayar'),
  done('selesai');

  const OrderStatus(this.label);

  final String label;
}

enum OrderLineType { item, addon, delivery }

class OrderLine {
  const OrderLine(this.label, this.price, {this.type = OrderLineType.item});

  final String label;
  final int price;
  final OrderLineType type;
}

/// Kelompok baris rincian. [title] dipakai pada burger racikan (Roti, Patty, …).
class OrderSection {
  const OrderSection({this.title, required this.lines});

  final String? title;
  final List<OrderLine> lines;
}

/// Pesanan yang belum dikonfirmasi pembayarannya oleh pengguna.
class OrderDraft {
  const OrderDraft({
    required this.category,
    required this.title,
    required this.detailTitle,
    required this.image,
    required this.sections,
    this.rating,
  });

  final String category;
  final String title;
  final String detailTitle;
  final String image;
  final List<OrderSection> sections;

  /// Kosong untuk burger racikan karena belum punya penilaian.
  final double? rating;

  bool get isCustom => rating == null;

  int get total => sections
      .expand((section) => section.lines)
      .fold(0, (sum, line) => sum + line.price);
}

class Order {
  const Order({
    required this.id,
    required this.draft,
    required this.paymentMethod,
    required this.status,
  });

  final String id;
  final OrderDraft draft;
  final PaymentMethod paymentMethod;
  final OrderStatus status;

  Order copyWith({OrderStatus? status}) => Order(
    id: id,
    draft: draft,
    paymentMethod: paymentMethod,
    status: status ?? this.status,
  );
}
