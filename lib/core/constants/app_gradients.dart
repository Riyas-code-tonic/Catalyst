import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Reusable gradient definitions for the Catalyst design system.
abstract final class AppGradients {
  /// Primary: soft blue → lavender (backgrounds, headers)
  static const primary = LinearGradient(
    colors: [AppColors.primary, AppColors.secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Accent: lavender → pink (cards, CTAs)
  static const accent = LinearGradient(
    colors: [AppColors.secondary, AppColors.accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Highlight: pink → deep magenta (rare, hero moments)
  static const highlightGradient = LinearGradient(
    colors: [AppColors.accent, AppColors.highlight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Dark mode card shimmer
  static const darkCard = LinearGradient(
    colors: [Color(0xFF1E293B), Color(0xFF2D3B50)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Bottom nav active indicator
  static const navIndicator = LinearGradient(
    colors: [AppColors.accent, AppColors.highlight],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
