import '../models/address.dart';

/// Data contoh alamat pengiriman.
abstract final class AddressData {
  static const _detail =
      'Jalan burger gang kebab nomor 40 pangkalan fast food asia burger';

  static const initial = [
    Address(id: 'address-1', name: 'Rumah', detail: _detail),
    Address(id: 'address-2', name: 'Rumah', detail: _detail),
    Address(id: 'address-3', name: 'Rumah', detail: _detail),
  ];
}
