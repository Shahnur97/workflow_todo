import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  //Headlines use Plus Jakarta Sans
  static final headlineXl = GoogleFonts.plusJakartaSans(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    height: 34/26,
    letterSpacing: -0.65,
    color: AppColors.ink,
  );

  static final headLineMd = GoogleFonts.plusJakartaSans(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 28/20,
    letterSpacing: -0.3,
    color: AppColors.ink,
  );

  //Body and labels use Geist
  static final bodyMd = GoogleFonts.geist(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20/14,
    letterSpacing: -0.07,
    color: AppColors.ink
  );

  static final labelLg = GoogleFonts.geist(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 20/14,
    color: AppColors.ink,
  );

  static final labelSm = GoogleFonts.geist(
    fontSize: 10,
    fontWeight: FontWeight.w600,
    height: 14/10,
    letterSpacing: 0.4,
    color: AppColors.textSecondary,
  );
}
