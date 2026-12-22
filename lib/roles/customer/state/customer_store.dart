import 'package:flutter/widgets.dart';

import '../address/data/address_data.dart';
import '../address/models/address.dart';
import '../order/data/order_data.dart';
import '../order/models/order.dart';
import '../order/models/payment_method.dart';
import '../profile/models/user_profile.dart';
import '../shell/customer_tab.dart';

/// State sementara (di memori) untuk peran pelanggan.
///
/// Belum terhubung ke backend; isi awalnya berasal dari data contoh.
class CustomerStore extends ChangeNotifier {
  CustomerStore() {
    _load();
  }

  late CustomerTab _tab;
  late List<Address> _addresses;
  late String? _selectedAddressId;
  late List<Order> _orders;
  late UserProfile _profile;
  int _nextId = 100;

  void _load() {
    _tab = CustomerTab.home;
    _addresses = [...AddressData.initial];
    _selectedAddressId = _addresses.first.id;
    _orders = [...OrderData.initial];
    _profile = UserProfile.sample;
  }

  /// Mengembalikan semua data ke kondisi awal, dipakai saat keluar akun.
  void reset() {
    _load();
    notifyListeners();
  }

  // Navigasi bawah
  CustomerTab get tab => _tab;

  void selectTab(CustomerTab tab) {
    if (_tab == tab) return;
    _tab = tab;
    notifyListeners();
  }

  // Alamat
  List<Address> get addresses => List.unmodifiable(_addresses);

  Address? get selectedAddress {
    for (final address in _addresses) {
      if (address.id == _selectedAddressId) return address;
    }
    return _addresses.firstOrNull;
  }

  void selectAddress(Address address) {
    _selectedAddressId = address.id;
    notifyListeners();
  }

  void addAddress({required String name, required String detail}) {
    _addresses.add(
      Address(id: 'address-${_nextId++}', name: name, detail: detail),
    );
    notifyListeners();
  }

  void insertAddress(int index, Address address) {
    _addresses.insert(index.clamp(0, _addresses.length), address);
    notifyListeners();
  }

  void removeAddress(Address address) {
    _addresses.removeWhere((item) => item.id == address.id);
    notifyListeners();
  }

  // Pesanan
  List<Order> get activeOrders => [
    for (final order in _orders)
      if (order.status != OrderStatus.done) order,
  ];

  List<Order> get finishedOrders => [
    for (final order in _orders)
      if (order.status == OrderStatus.done) order,
  ];

  Order? orderById(String id) {
    for (final order in _orders) {
      if (order.id == id) return order;
    }
    return null;
  }

  Order placeOrder(OrderDraft draft, PaymentMethod method) {
    final order = Order(
      id: 'order-${_nextId++}',
      draft: draft,
      paymentMethod: method,
      status: OrderStatus.unpaid,
    );
    _orders.insert(0, order);
    notifyListeners();
    return order;
  }

  void payOrder(String id) {
    final index = _orders.indexWhere((order) => order.id == id);
    if (index < 0) return;
    _orders[index] = _orders[index].copyWith(status: OrderStatus.paid);
    notifyListeners();
  }

  void cancelOrder(String id) {
    _orders.removeWhere((order) => order.id == id);
    notifyListeners();
  }

  // Profil
  UserProfile get profile => _profile;

  void updateProfile(UserProfile profile) {
    _profile = profile;
    notifyListeners();
  }
}

/// Menyediakan [CustomerStore] ke seluruh widget di bawahnya.
class CustomerScope extends InheritedNotifier<CustomerStore> {
  const CustomerScope({
    super.key,
    required CustomerStore store,
    required super.child,
  }) : super(notifier: store);

  /// Berlangganan perubahan, dipakai di dalam `build`.
  static CustomerStore watch(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CustomerScope>()!.notifier!;

  /// Membaca tanpa berlangganan, dipakai di dalam callback.
  static CustomerStore read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<CustomerScope>()!.notifier!;
}
