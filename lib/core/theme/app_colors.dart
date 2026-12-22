import 'package:flutter/material.dart';

/// Palet warna SiBurgi, diambil dari halaman Design System di Figma.
abstract final class AppColors {
  // Hijau
  static const primary = Color(0xFF649E49);
  static const primaryDark = Color(0xFF477832);
  static const primaryDarker = Color(0xFF2F5122);
  static const primaryLight = Color(0xFF82C95F);
  static const neon = Color(0xFFA2F476);
  static const pale = Color(0xFFCAE7AD);
  static const paler = Color(0xFFE3F3D6);
  static const border = Color(0xFFB9EE98);

  // Kuning
  static const yellow = Color(0xFFEFCC52);
  static const star = Color(0xFFE8CF4B);
  static const cream = Color(0xFFFDF9E4);

  // Netral
  static const background = Color(0xFFFEFAF9);
  static const surface = Colors.white;
  static const field = Color(0xFFEDE7E7);
  static const text = Colors.black;
  static const textMuted = Color(0xFF686C67);
  static const inactive = Color(0xFF8B918A);
  static const authBackground = Color(0xFF091404);

  // Status
  static const danger = Color(0xFFE24E44);
  static const unpaid = Color(0xFFDDA9A6);
}
