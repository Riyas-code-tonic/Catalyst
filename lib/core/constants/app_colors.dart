import 'package:flutter/material.dart';

/// Catalyst brand palette and semantic color tokens.
///
/// Usage: Always reference these instead of hardcoded hex values.
/// Both light and dark variants live here so the theme can switch cleanly.
abstract final class AppColors {
  // ── Brand palette ──────────────────────────────────────────────
  static const primary      = Color(0xFFC4E4FF); // soft blue
  static const secondary    = Color(0xFFD895DA); // lavender
  static const accent       = Color(0xFFD6589F); // pink (buttons, active)
  static const highlight    = Color(0xFFD20062); // deep magenta (rare)

  // ── Light mode ─────────────────────────────────────────────────
  static const lightBg         = Color(0xFFF4F8FF);
  static const lightSurface    = Color(0xFFFFFFFF);
  static const lightCard       = Color(0xFFFFFFFF);
  static const lightText       = Color(0xFF1A1A2E);
  static const lightTextSecondary = Color(0xFF64748B);
  static const lightDivider    = Color(0xFFE2E8F0);
  static const lightShimmerBase = Color(0xFFE2E8F0);
  static const lightShimmerHighlight = Color(0xFFF8FAFC);

  // ── Dark mode ──────────────────────────────────────────────────
  static const darkBg          = Color(0xFF0F172A);
  static const darkSurface     = Color(0xFF1E293B);
  static const darkCard        = Color(0xFF1E293B);
  static const darkText        = Color(0xFFF1F5F9);
  static const darkTextSecondary = Color(0xFF94A3B8);
  static const darkDivider     = Color(0xFF334155);
  static const darkShimmerBase = Color(0xFF334155);
  static const darkShimmerHighlight = Color(0xFF475569);

  // Brighter accent variants for dark mode readability
  static const accentDark    = Color(0xFFE06AAF);
  static const highlightDark = Color(0xFFFF1A75);
  static const secondaryDark = Color(0xFFE4ACE6);

  // ── Semantic ───────────────────────────────────────────────────
  static const success = Color(0xFF10B981);
  static const error   = Color(0xFFEF4444);
  static const warning = Color(0xFFF59E0B);
  static const info    = Color(0xFF3B82F6);

  // ── Priority badges ────────────────────────────────────────────
  static const priorityLow    = Color(0xFF60A5FA);
  static const priorityMedium = Color(0xFFFBBF24);
  static const priorityHigh   = Color(0xFFEF4444);
}
