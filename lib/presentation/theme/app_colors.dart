import 'package:flutter/material.dart';

/// Design tokens matching the period tracker and home UI references.
abstract final class AppColors {
  /// Home + global scaffold background.
  static const Color backgroundPink = Color(0xFFFEF2F4);
  static const Color charcoal = Color(0xFF2B2B35);
  static const Color greetingPink = Color(0xFFE95C85);
  static const Color subtitleGray = Color(0xFF8E8E93);
  static const Color navyCard = Color(0xFF232431);

  /// Chat / Sakhi hero & bottom bar (design ref ~#222539).
  static const Color navyNav = Color(0xFF222539);
  static const Color chatHeroNavy = Color(0xFF222539);

  /// Sakhi accent (~#F77395 / #F16E8E).
  static const Color sakhiAccent = Color(0xFFF77395);
  static const Color chipBorder = Color(0xFFE5E7EB);
  static const Color inputHint = Color(0xFF9CA3AF);
  static const Color faqShadow = Color(0x14000000);
  static const Color hormonesYellow = Color(0xFFFFC82A);
  static const Color pcosGreen = Color(0xFF34C759);
  static const Color calendarButtonBg = Color(0xFFFFE8ED);
  static const Color coral = Color(0xFFFF5C7A);
  static const Color coralDark = Color(0xFFE84D6B);
  static const Color gradientStart = Color(0xFFFF6B7A);
  static const Color gradientEnd = Color(0xFFFF8FA3);
  static const Color alertBorder = Color(0xFFF5C4CF);
  static const Color alertBg = Color(0xFFFFF0F3);
  static const Color alertText = Color(0xFFD94D6A);
  static const Color labelMuted = Color(0xFFB8A8B0);
  static const Color cycleStatusLabel = Color(0xFFE8A0B0);
  static const Color grayInactive = Color(0xFF9CA3AF);
  static const Color grayCaption = Color(0xFF8B9099);
  static const Color white = Color(0xFFFFFFFF);
  static const Color analysisCardBg = Color(0xFFFFFFFF);
  static const Color legendPeriod = Color(0xFFFF6B8A);
  static const Color legendFollicular = Color(0xFFC4A8F0);
  static const Color legendFertile = Color(0xFFFFB27A);
  static const Color legendLuteal = Color(0xFF3D4558);
  static const Color medicalBody = Color(0xFFC8CCD4);
  static const Color statusSubtextLavender = Color(0xFFC4C2D4);
  static const Color logPeriodsButtonBg = Color(0xFF343746);
  static const Color logPeriodsButtonBorder = Color(0xFF4A4E5C);
  static const Color doctorChevronBg = Color(0xFF5C2840);
  static const Color pregnancyCardBorder = Color(0xFFF5D0DC);
  static const Color pregnancyCardBg = Color(0xFFFFFBFC);
  static const Color outlineButtonBorder = Color(0xFFD1D5DB);
  static const Color navActiveBg = Color(0xFF3D2535);
  static const Color privacyBannerBg = Color(0xFFFFF0F3);
  static const Color privacyBannerBorder = Color(0xFFF5C4CF);
  static const Color privacyText = Color(0xFFC75C78);
  static const Color privacyIcon = Color(0xFFE84D6B);
  static const Color postCategoryTagBg = Color(0xFFFFE8ED);
  static const Color postCategoryTagText = Color(0xFFD94D6A);

  /// Add-post screen background (ref ~#FFF5F7).
  static const Color composeBackground = Color(0xFFFFF5F7);
  static const Color composeFieldBg = Color(0xFFFFF8FA);
  static const Color composeFieldBorder = Color(0xFFFFD1DC);
  static const Color topicChipPinkBorder = Color(0xFFFFB7C5);

  /// Primary actions on compose (ref ~#F06292).
  static const Color postActionPink = Color(0xFFF06292);
  /// Splash / brand (Aarogyini).
  static const Color splashBackground = Color(0xFFFDE9ED);
  static const Color splashBrandMagenta = Color(0xFFE55C8E);
  static const LinearGradient coralHorizontal = LinearGradient(
    colors: [gradientStart, gradientEnd],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
