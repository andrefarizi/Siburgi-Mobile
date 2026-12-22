import 'package:flutter_test/flutter_test.dart';
import 'package:siburgi/roles/customer/order/models/order.dart';
import 'package:siburgi/roles/customer/order/models/payment_method.dart';
import 'package:siburgi/roles/customer/shell/customer_tab.dart';
import 'package:siburgi/roles/customer/state/customer_store.dart';

void main() {
  late CustomerStore store;

  setUp(() => store = CustomerStore());
  tearDown(() => store.dispose());

  test('pesanan baru belum dibayar, lalu bisa dibayar atau dibatalkan', () {
    final draft = store.activeOrders.first.draft;
    final order = store.placeOrder(draft, PaymentMethod.dana);
    expect(store.activeOrders.first.id, order.id);
    expect(store.orderById(order.id)!.status, OrderStatus.unpaid);

    store.payOrder(order.id);
    expect(store.orderById(order.id)!.status, OrderStatus.paid);

    store.cancelOrder(order.id);
    expect(store.orderById(order.id), isNull);
  });

  test('menghapus alamat terpilih memindahkan pilihan ke alamat lain', () {
    final selected = store.selectedAddress!;
    store.removeAddress(selected);
    expect(store.selectedAddress, store.addresses.first);

    for (final address in store.addresses) {
      store.removeAddress(address);
    }
    expect(store.selectedAddress, isNull);
  });

  test('reset mengembalikan data awal', () {
    store
      ..selectTab(CustomerTab.profile)
      ..addAddress(name: 'Kantor', detail: 'Jalan contoh')
      ..reset();
    expect(store.tab, CustomerTab.home);
    expect(store.addresses, hasLength(3));
  });
}
