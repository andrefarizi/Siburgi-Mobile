import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../shared/widgets/app_popup.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../widgets/auth_layout.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  // TODO: sambungkan ke API pendaftaran. Saat ini baru tampilan saja.
  Future<void> _submit(BuildContext context) async {
    FocusScope.of(context).unfocus();
    await showBurgiPopup(
      context,
      image: AppImages.burgiCheer,
      title: 'Akun Berhasil Dibuat!',
      message:
          'Selamat datang di SiBurgi! Sekarang kamu bisa pesan burger '
          'favoritmu dengan mudah.',
    );
    if (context.mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    void backToLogin() => Navigator.of(context).pop();
    return AuthLayout(
      title: 'Selamat Datang',
      subtitle: 'Silahkan Membuat akun anda',
      submitLabel: 'Daftar',
      onSubmit: () => _submit(context),
      switchQuestion: 'Sudah mempunyai akun?',
      switchLabel: 'Masuk',
      onSwitch: backToLogin,
      onBack: backToLogin,
      fields: const [
        AppTextField(label: 'Nama Pengguna', hint: 'Contoh nama'),
        SizedBox(height: 16),
        AppTextField(
          label: 'Email',
          hint: 'example@gmail.com',
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 16),
        AppTextField(
          label: 'Kata Sandi',
          hint: '****************',
          obscureText: true,
        ),
        SizedBox(height: 16),
        AppTextField(
          label: 'Konfirmasi Kata Sandi',
          hint: '****************',
          obscureText: true,
          textInputAction: TextInputAction.done,
        ),
      ],
    );
  }
}
