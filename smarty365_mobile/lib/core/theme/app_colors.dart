import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  static const primary = Color(0xFF2563EB);
  static const primaryDark = Color(0xFF1D4ED8);
  static const primaryLight = Color(0xFF3B82F6);
  static const accent = Color(0xFF8B5CF6);
  static const success = Color(0xFF10B981);
  static const warning = Color(0xFFF59E0B);
  static const danger = Color(0xFFEF4444);

  static const background = Color(0xFFF6F8FB);
  static const surface = Colors.white;
  static const surfaceTint = Color(0xFFF1F5F9);

  static const ink900 = Color(0xFF0F172A);
  static const ink800 = Color(0xFF1E293B);
  static const ink700 = Color(0xFF334155);
  static const ink600 = Color(0xFF475569);
  static const ink500 = Color(0xFF64748B);
  static const ink400 = Color(0xFF94A3B8);
  static const ink300 = Color(0xFFCBD5E1);
  static const ink200 = Color(0xFFE2E8F0);
  static const ink100 = Color(0xFFF1F5F9);
  static const border = Color(0xFFE6EAF2);
}

class AppShadows {
  const AppShadows._();

  static const soft = [
    BoxShadow(color: Color(0x0F0F172A), blurRadius: 14, offset: Offset(0, 4)),
  ];

  static const card = [
    BoxShadow(color: Color(0x0A0F172A), blurRadius: 18, offset: Offset(0, 6)),
  ];

  static const hero = [
    BoxShadow(color: Color(0x332563EB), blurRadius: 32, offset: Offset(0, 14)),
  ];
}
