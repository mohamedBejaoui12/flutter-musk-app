import 'package:flutter/material.dart';

class AppColors {
  // Backgrounds — warm off-white palette
  static const Color background = Color(0xFFFAFAF9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F5F4);

  // Brand — warm neutral premium
  static const Color primary = Color(0xFF1C1917);
  static const Color accent = Color(0xFFA16207);      // warm amber gold
  static const Color accentLight = Color(0xFFFEF3C7); // soft amber glow

  // Text
  static const Color textPrimary = Color(0xFF1C1917);
  static const Color textSecondary = Color(0xFF78716C);
  static const Color textMuted = Color(0xFFA8A29E);

  // Functional
  static const Color error = Color(0xFFDC2626);
  static const Color success = Color(0xFF16A34A);
  static const Color badge = Color(0xFFDC2626);

  // Borders & Dividers
  static const Color divider = Color(0xFFE7E5E4);
  static const Color border = Color(0xFFE7E5E4);
  static const Color borderLight = Color(0xFFF5F5F4);

  // Special Offer card backgrounds
  static const Color offerCard1 = Color(0xFF1C1917); // 30% – warm near-black
  static const Color offerCard2 = Color(0xFF44403C); // 25% – warm stone
  static const Color offerCard3 = Color(0xFF78350F); // 40% – deep amber
  static const Color offerCard4 = Color(0xFF292524); // 20% – soft charcoal

  // Shadows — layered "stack of paper" feel
  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: const Color(0xFF1C1917).withValues(alpha: 0.07),
          blurRadius: 24,
          spreadRadius: 0,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: const Color(0xFF1C1917).withValues(alpha: 0.03),
          blurRadius: 6,
          spreadRadius: 0,
          offset: const Offset(0, 1),
        ),
      ];

  static List<BoxShadow> get softShadow => [
        BoxShadow(
          color: const Color(0xFF1C1917).withValues(alpha: 0.05),
          blurRadius: 16,
          spreadRadius: 0,
          offset: const Offset(0, 2),
        ),
      ];

  static List<BoxShadow> get elevatedShadow => [
        BoxShadow(
          color: const Color(0xFF1C1917).withValues(alpha: 0.12),
          blurRadius: 40,
          spreadRadius: 0,
          offset: const Offset(0, 12),
        ),
        BoxShadow(
          color: const Color(0xFF1C1917).withValues(alpha: 0.05),
          blurRadius: 12,
          spreadRadius: 0,
          offset: const Offset(0, 2),
        ),
      ];
}
