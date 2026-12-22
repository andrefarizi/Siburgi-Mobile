import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_icon.dart';
import '../../../../shared/widgets/page_header.dart';
import '../../../../shared/widgets/ringed_avatar.dart';
import '../../state/customer_store.dart';
import '../models/user_profile.dart';
import '../widgets/edit_field_popup.dart';
import '../widgets/info_tile.dart';

class PersonalInfoScreen extends StatelessWidget {
  const PersonalInfoScreen({super.key});

  Future<void> _edit(
    BuildContext context, {
    required String label,
    required UserProfile Function(UserProfile profile, String value) apply,
    String initialValue = '',
    bool obscureText = false,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) async {
    final store = CustomerScope.read(context);
    final value = await showEditFieldPopup(
      context,
      label: label,
      initialValue: initialValue,
      obscureText: obscureText,
      maxLines: maxLines,
      keyboardType: keyboardType,
    );
    if (value != null) store.updateProfile(apply(store.profile, value));
  }

  @override
  Widget build(BuildContext context) {
    final profile = CustomerScope.watch(context).profile;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const PageHeader(title: 'Info Pribadi'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                children: [
                  _buildHeader(context, profile),
                  const SizedBox(height: 20),
                  _Panel(
                    child: Column(
                      spacing: 12,
                      children: [
                        InfoTile(
                          icon: AppIcons.navProfile,
                          label: 'Nama',
                          value: profile.fullName,
                          onEdit: () => _edit(
                            context,
                            label: 'Nama',
                            initialValue: profile.fullName,
                            apply: (p, value) => p.copyWith(fullName: value),
                          ),
                        ),
                        InfoTile(
                          icon: AppIcons.mail,
                          label: 'Email',
                          value: profile.email,
                          onEdit: () => _edit(
                            context,
                            label: 'Email',
                            initialValue: profile.email,
                            keyboardType: TextInputType.emailAddress,
                            apply: (p, value) => p.copyWith(email: value),
                          ),
                        ),
                        InfoTile(
                          icon: AppIcons.phone,
                          label: 'No Handphone',
                          value: profile.phone,
                          onEdit: () => _edit(
                            context,
                            label: 'No Handphone',
                            initialValue: profile.phone,
                            keyboardType: TextInputType.phone,
                            apply: (p, value) => p.copyWith(phone: value),
                          ),
                        ),
                        InfoTile(
                          icon: AppIcons.lock,
                          label: 'Kata Sandi',
                          value: profile.password,
                          onEdit: () => _edit(
                            context,
                            label: 'Kata Sandi',
                            obscureText: true,
                            // Yang disimpan hanya bintang, bukan sandi aslinya.
                            apply: (p, value) =>
                                p.copyWith(password: '*' * value.length),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  _buildBio(context, profile),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, UserProfile profile) {
    return Row(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            const RingedAvatar(image: AppImages.avatarUser, size: 100),
            Positioned(
              right: -2,
              bottom: -2,
              child: Material(
                color: AppColors.primaryLight,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: IconButton(
                  tooltip: 'Ubah foto profil',
                  visualDensity: VisualDensity.compact,
                  // TODO: sambungkan ke pemilih foto.
                  onPressed: () => ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      const SnackBar(
                        content: Text('Ganti foto profil belum tersedia'),
                      ),
                    ),
                  icon: const AppIcon(
                    AppIcons.edit,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 24),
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
    );
  }

  Widget _buildBio(BuildContext context, UserProfile profile) {
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('Bio', style: AppTextStyles.subtitle),
              IconButton(
                tooltip: 'Ubah Bio',
                visualDensity: VisualDensity.compact,
                onPressed: () => _edit(
                  context,
                  label: 'Bio',
                  initialValue: profile.bio,
                  maxLines: 3,
                  apply: (p, value) => p.copyWith(bio: value),
                ),
                icon: const AppIcon(AppIcons.edit, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 62),
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.field,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(profile.bio, style: AppTextStyles.bodySmall),
          ),
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary),
      ),
      child: child,
    );
  }
}
