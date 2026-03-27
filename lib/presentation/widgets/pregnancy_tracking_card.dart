import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import 'app_svg_icon.dart';

/// Bordered card with pregnancy tracking options.
class PregnancyTrackingCard extends StatelessWidget {
  const PregnancyTrackingCard({
    super.key,
    required this.onPregnant,
    required this.onDontTrack,
    required this.onChat,
  });

  final VoidCallback onPregnant;
  final VoidCallback onDontTrack;
  final VoidCallback onChat;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        color: AppColors.pregnancyCardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.pregnancyCardBorder, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: AppColors.greetingPink.withValues(alpha: 0.06),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('👶', style: TextStyle(fontSize: 22)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Are you pregnant? Track Now',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                    color: AppColors.charcoal,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          PregnancyOptionButton(
            label: "I'm Pregnant",
            background: AppColors.coral,
            foreground: AppColors.white,
            leading: const AppSvgIcon(
              assetPath: 'assets/icons/baby.svg',
              color: AppColors.white,
              size: 22,
            ),
            onPressed: onPregnant,
            filled: true,
          ),
          const SizedBox(height: 10),
          PregnancyOptionButton(
            label: "I don't want to track",
            background: AppColors.white,
            foreground: AppColors.charcoal,
            leading: const AppSvgIcon(
              assetPath: 'assets/icons/x.svg',
              color: AppColors.charcoal,
              size: 20,
            ),
            onPressed: onDontTrack,
            filled: false,
          ),
          const SizedBox(height: 10),
          PregnancyOptionButton(
            label: "Let's chat",
            background: AppColors.white,
            foreground: AppColors.charcoal,
            leading: const AppSvgIcon(
              assetPath: 'assets/icons/message-circle.svg',
              color: AppColors.charcoal,
              size: 20,
            ),
            onPressed: onChat,
            filled: false,
          ),
        ],
      ),
    );
  }
}

class PregnancyOptionButton extends StatelessWidget {
  const PregnancyOptionButton({
    super.key,
    required this.label,
    required this.leading,
    required this.onPressed,
    required this.background,
    required this.foreground,
    required this.filled,
  });

  final String label;
  final Widget leading;
  final VoidCallback onPressed;
  final Color background;
  final Color foreground;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: filled
                ? null
                : Border.all(color: AppColors.outlineButtonBorder, width: 1),
          ),
          child: Row(
            children: [
              leading,
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: foreground,
                  ),
                ),
              ),
              AppSvgIcon(
                assetPath: 'assets/icons/chevron-right.svg',
                color: filled ? AppColors.white : AppColors.grayInactive,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
