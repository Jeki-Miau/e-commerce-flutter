import 'package:flutter/material.dart';

/// Satu-satunya tempat nilai warna mentah (`Color(0xFF...)`) boleh ditulis.
/// File lain wajib mereferensikan konstanta di sini.
class AppColors {
  const AppColors._();

  static const Color primary = Color(0xFF2E5BFF);
  static const Color primaryDark = Color(0xFF1E3FB8);
  static const Color background = Color(0xFFF7F8FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color fieldFill = Color(0xFFF1F3F9);
  static const Color border = Color(0xFFD8DDE8);
  static const Color textPrimary = Color(0xFF1B2333);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color error = Color(0xFFD64545);
  static const Color onPrimary = Color(0xFFFFFFFF);
}
