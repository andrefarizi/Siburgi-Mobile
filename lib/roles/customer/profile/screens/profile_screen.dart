import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_popup.dart';
import '../../../../shared/widgets/curved_header.dart';
import '../../../../shared/widgets/ringed_avatar.dart';
import '../../shell/widgets/customer_nav_bar.dart';
import '../../state/customer_store.dart';
import '../widgets/settings_tile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final store = CustomerScope.read(context);
    final navigator = Navigator.of(context);
    final confirmed = await showBurgiPopup(
      context,
      image: AppImages.burgiThink,
      title: 'Keluar?',
      message:
          'Apakah anda yakin Keluar dari akun ini ? anda harus masuk kembali '
          'saat memuat ulang aplikasi',
      confirmLabel: 'Konfirmasi',
      cancelLabel: 'Kembali',
    );
    if (!confirmed) return;
    navigator.pushNamedAndRemoveUntil(AppRoutes.login, (_) => false);
    store.reset();
  }

  @override
  Widget build(BuildContext context) {
    final profile = CustomerScope.watch(context).profile;
    final padding = MediaQuery.paddingOf(context);
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Stack(
        children: [
          CurvedHeader(height: padding.top + 258),
          Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              padding.top + 14,
              20,
              CustomerNavBar.height + padding.bottom + 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Profil', style: AppTextStyles.heading),
                const SizedBox(height: 22),
                _Card(
                  padding: const EdgeInsets.fromLTRB(13, 11, 13, 11),
                  child: Row(
                    children: [
                      const RingedAvatar(
                        image: AppImages.avatarUser,
                        size: 100,
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              profile.displayName,
                              style: AppTextStyles.title.copyWith(
                                color: AppColors.primaryDarker,
                              ),
                            ),
                            Text(profile.bio, style: AppTextStyles.caption),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                _Card(
                  padding: const EdgeInsets.fromLTRB(17, 16, 17, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(left: 4),
                        child: Text(
                          'Pengaturan',
                          style: AppTextStyles.subtitle,
                        ),
                      ),
                      const SizedBox(height: 22),
                      SettingsTile(
                        icon: AppIcons.navProfile,
                        label: 'Info Pribadi',
                        onTap: () =>
                            Navigator.of(context)
                                .pushNamed(AppRoutes.personalInfo),
                      ),
                      const SizedBox(height: 12),
                      SettingsTile(
                        icon: AppIcons.map,
                        label: 'Alamat Pengiriman',
                        onTap: () =>
                            Navigator.of(context)
                                .pushNamed(AppRoutes.addresses),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                AppButton(
                  label: 'Keluar',
                  variant: AppButtonVariant.danger,
                  leadingIcon: AppIcons.logout,
                  height: 60,
                  onPressed: () => _logout(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child, required this.padding});

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primaryDark),
      ),
      child: child,
    );
  }
}
