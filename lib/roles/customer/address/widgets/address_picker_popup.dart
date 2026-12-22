import 'package:flutter/material.dart';

import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_checkbox.dart';
import '../../../../shared/widgets/app_popup.dart';
import '../../../../shared/widgets/popup_header.dart';
import '../../state/customer_store.dart';
import '../models/address.dart';
import 'address_card.dart';

/// Popup "Pilih Alamat Anda". Pilihan disimpan ke store saat dikonfirmasi.
Future<void> showAddressPicker(BuildContext context) async {
  final store = CustomerScope.read(context);
  final address = await showAppPopup<Address>(
    context,
    builder: (_) => _AddressPicker(
      addresses: store.addresses,
      initial: store.selectedAddress,
    ),
  );
  if (address != null) store.selectAddress(address);
}

class _AddressPicker extends StatefulWidget {
  const _AddressPicker({required this.addresses, required this.initial});

  final List<Address> addresses;
  final Address? initial;

  @override
  State<_AddressPicker> createState() => _AddressPickerState();
}

class _AddressPickerState extends State<_AddressPicker> {
  late Address? _selected = widget.initial;

  @override
  Widget build(BuildContext context) {
    final selected = _selected;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 26),
      child: Column(
        children: [
          const PopupHeader(title: 'Pilih Alamat Anda'),
          const SizedBox(height: 26),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                for (final address in widget.addresses) ...[
                  AddressCard(
                    address: address,
                    iconSize: 36,
                    leading: AppCheckbox(
                      value: address.id == selected?.id,
                      size: 22,
                    ),
                    onTap: () => setState(() => _selected = address),
                  ),
                  const SizedBox(height: 12),
                ],
                const SizedBox(height: 48),
                AppButton(
                  label: 'Konfirmasi',
                  onPressed: selected == null
                      ? null
                      : () => Navigator.of(context).pop(selected),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
