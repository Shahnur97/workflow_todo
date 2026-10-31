import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand
  static const primary = Color(0xFF2563EB); // cobalt: FAB, active tab, focus
  static const ink = Color(
    0xFF0F172A,
  ); // slate charcoal: headings, solid buttons
  static const amber = Color(0xFFF59E0B); // medium priority, time markers
  static const success = Color(0xFF10B981); // completed states

  // Neutrals
  static const canvas = Color(0xFFFAFAFA); // app background
  static const card = Color(0xFFFFFFFF); // cards, sheets, nav bar
  static const border = Color(0xFFE2E8F0); // hairline borders
  static const textSecondary = Color(0xFF64748B);
  static const textSubtle = Color(0xFF94A3B8); // placeholders, completed text

  //Priority chips: tinted fill + stronger text
  static const highText = Color(0xFFDC2626);
  static const highfill = Color(0x14EF4444);
  static const mediumText = Color(0xFFD97706);
  static const mediumFill = Color(0x14F59E0B);
  static const lowText = Color(0xFF475569);
  static const lowFill = Color(0xFFF1F5F9);
}
