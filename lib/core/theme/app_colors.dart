// lib/core/theme/app_colors.dart

import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); // prevent instantiation

  // ── Icon Blue ──
  static const Color primeBlue = Color(0xff4D73FF); // biru tombol
  static const Color textBlue = Color(0xff2563eb); // merah sun Japan
  static const Color borderBlue = Color(0xff60a5fa); // merah sun Japan

  // ── Background ──
  static const Color scaffold = Color(0xFFF5F0EB); // krem halaman
  static const Color card = Color(0xFFFFFFFF); // putih card

  // ── Bottom Nav ──
  static const Color navBg = Color(0xFF1A1A2E); // navy gelap
  static const Color navActive = Color(0xFFFFFFFF); // icon/label aktif
  static const Color navInactive = Color(0x61FFFFFF); // = white38

  // ── Text ──
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF9E9E9E);
  static const Color textOnDark = Color(0xFFFFFFFF);

  // ── Misc ──
  static const Color star = Color(0xFFFFC107); // rating bintang
  static const Color seeAll = Color(0xFFFFB74D); // orange "See all"
}
