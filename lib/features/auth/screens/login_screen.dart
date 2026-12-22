import 'package:flutter/material.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_checkbox.dart';
import '../../../shared/widgets/app_popup.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../widgets/auth_layout.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _rememberMe = false;

  // TODO: sambungkan ke API autentikasi. Saat ini baru tampilan saja.
  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    await showBurgiPopup(
      context,
      image: AppImages.burgiDrink,
      title: 'Selamat Datang Kembali!',
      message: 'Kamu berhasil masuk.\nYuk, lanjutkan pesan burger favoritmu',
    );
    if (!mounted) return;
    Navigator.of(context)
        .pushNamedAndRemoveUntil(AppRoutes.customerShell, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Selamat Kembali',
      subtitle: 'Silahkan Masuk Menggunakan akun anda',
      submitLabel: 'Masuk',
      onSubmit: _submit,
      switchQuestion: 'Belum mempunyai akun?',
      switchLabel: 'Daftar',
      onSwitch: () => Navigator.of(context).pushNamed(AppRoutes.register),
      onBack: () =>
          Navigator.of(context).pushReplacementNamed(AppRoutes.onboarding),
      fields: [
        const AppTextField(label: 'Nama Pengguna', hint: 'Contoh nama'),
        const SizedBox(height: 18),
        const AppTextField(
          label: 'Kata Sandi',
          hint: '****************',
          obscureText: true,
          textInputAction: TextInputAction.done,
        ),
        const SizedBox(height: 12),
        AppCheckboxTile(
          label: 'Ingat saya',
          labelStyle: AppTextStyles.caption,
          value: _rememberMe,
          onChanged: (value) => setState(() => _rememberMe = value),
        ),
      ],
    );
  }
}
