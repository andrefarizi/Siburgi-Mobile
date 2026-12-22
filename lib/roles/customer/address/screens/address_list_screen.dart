import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_icon.dart';
import '../../../../shared/widgets/page_header.dart';
import '../../state/customer_store.dart';
import '../models/address.dart';
import '../widgets/address_card.dart';

class AddressListScreen extends StatelessWidget {
  const AddressListScreen({super.key});

  void _remove(BuildContext context, Address address) {
    final store = CustomerScope.read(context);
    final index = store.addresses.indexOf(address);
    store.removeAddress(address);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Alamat ${address.name} dihapus'),
          action: SnackBarAction(
            label: 'Urungkan',
            onPressed: () => store.insertAddress(index, address),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final addresses = CustomerScope.watch(context).addresses;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const PageHeader(title: 'Alamat Pengiriman'),
            Expanded(
              child: addresses.isEmpty
                  ? const Center(
                      child: Text(
                        'Belum ada alamat tersimpan',
                        style: AppTextStyles.body,
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                      itemCount: addresses.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 20),
                      itemBuilder: (context, index) {
                        final address = addresses[index];
                        return AddressCard(
                          address: address,
                          trailing: IconButton(
                            tooltip: 'Hapus alamat',
                            onPressed: () => _remove(context, address),
                            icon: const AppIcon(
                              AppIcons.trash,
                              size: 26,
                              color: AppColors.danger,
                            ),
                          ),
                        );
                      },
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              child: AppButton(
                label: 'Tambah Alamat',
                raised: true,
                height: 60,
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.addAddress),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
