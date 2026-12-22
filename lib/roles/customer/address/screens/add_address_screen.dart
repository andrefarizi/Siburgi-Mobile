import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_icon.dart';
import '../../../../shared/widgets/app_popup.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/circle_back_button.dart';
import '../../state/customer_store.dart';
import '../../tracking/widgets/map_label.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final _nameController = TextEditingController();
  final _detailController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _detailController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    final detail = _detailController.text.trim();
    if (name.isEmpty || detail.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Isi nama tempat dan detail alamat dulu, ya'),
          ),
        );
      return;
    }
    FocusScope.of(context).unfocus();
    CustomerScope.read(context).addAddress(name: name, detail: detail);
    await showBurgiPopup(
      context,
      image: AppImages.burgiCheer,
      title: 'Alamat berhasil ditambahkan',
      message:
          'Alamat anda telah berhasil di tambahkan di dalam aplikasi SiBurgi',
    );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.paddingOf(context);
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final mapHeight = constraints.maxWidth * 772 / 689;
          final sheetTop = mapHeight - 24;
          return SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Stack(
                children: [
                  // TODO: ganti dengan peta interaktif saat API peta tersedia.
                  Image.asset(
                    AppImages.mapPicker,
                    width: constraints.maxWidth,
                    height: mapHeight,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: mapHeight * 0.43,
                    child: const Column(
                      children: [
                        MapLabel('Tandai Lokasi', color: AppColors.primary),
                        SizedBox(height: 2),
                        AppIcon(
                          AppIcons.location,
                          size: 48,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: sheetTop),
                    constraints: BoxConstraints(
                      minHeight: (constraints.maxHeight - sheetTop).clamp(
                        0,
                        double.infinity,
                      ),
                    ),
                    padding: EdgeInsets.fromLTRB(
                      20,
                      20,
                      20,
                      28 + padding.bottom,
                    ),
                    decoration: const BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                      boxShadow: [
                        BoxShadow(color: Color(0x33000000), blurRadius: 4),
                      ],
                    ),
                    child: Column(
                      children: [
                        AppTextField(
                          controller: _nameController,
                          label: 'Nama Tempat',
                          labelStyle: AppTextStyles.bodySmall,
                          hint: 'Contoh : Rumah',
                          outlined: false,
                        ),
                        const SizedBox(height: 14),
                        AppTextField(
                          controller: _detailController,
                          label: 'Detail Alamat',
                          labelStyle: AppTextStyles.bodySmall,
                          hint: 'jalan ..........',
                          outlined: false,
                          maxLines: 4,
                          keyboardType: TextInputType.streetAddress,
                          textInputAction: TextInputAction.done,
                          prefix: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: AppIcon(
                              AppIcons.location,
                              color: AppColors.primaryLight,
                            ),
                          ),
                        ),
                        const SizedBox(height: 28),
                        AppButton(
                          label: 'Simpan Alamat',
                          raised: true,
                          height: 60,
                          onPressed: _save,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: padding.top + 16,
                    left: 20,
                    child: const CircleBackButton(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
