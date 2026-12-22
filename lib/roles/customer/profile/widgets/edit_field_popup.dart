import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_popup.dart';
import '../../../../shared/widgets/app_text_field.dart';

/// Popup untuk mengubah satu data profil. Bernilai `null` bila dibatalkan.
Future<String?> showEditFieldPopup(
  BuildContext context, {
  required String label,
  String initialValue = '',
  bool obscureText = false,
  int maxLines = 1,
  TextInputType? keyboardType,
}) => showAppPopup<String>(
  context,
  builder: (_) => _EditField(
    label: label,
    initialValue: initialValue,
    obscureText: obscureText,
    maxLines: maxLines,
    keyboardType: keyboardType,
  ),
);

class _EditField extends StatefulWidget {
  const _EditField({
    required this.label,
    required this.initialValue,
    required this.obscureText,
    required this.maxLines,
    required this.keyboardType,
  });

  final String label;
  final String initialValue;
  final bool obscureText;
  final int maxLines;
  final TextInputType? keyboardType;

  @override
  State<_EditField> createState() => _EditFieldState();
}

class _EditFieldState extends State<_EditField> {
  late final _controller = TextEditingController(text: widget.initialValue);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final value = _controller.text.trim();
    Navigator.of(context).pop(value.isEmpty ? null : value);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        33,
        24,
        33,
        28 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        children: [
          Text(
            'Ubah ${widget.label}',
            style: AppTextStyles.title.copyWith(color: AppColors.primary),
          ),
          const SizedBox(height: 20),
          AppTextField(
            controller: _controller,
            hint: widget.label,
            obscureText: widget.obscureText,
            maxLines: widget.maxLines,
            keyboardType: widget.keyboardType,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 24),
          AppButton(label: 'Simpan', onPressed: _submit),
          const SizedBox(height: 10),
          AppButton(
            label: 'Batal',
            variant: AppButtonVariant.outlined,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
