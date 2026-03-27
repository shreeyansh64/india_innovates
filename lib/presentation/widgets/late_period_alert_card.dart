import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import 'app_svg_icon.dart';

class LatePeriodAlertCard extends StatelessWidget {
  const LatePeriodAlertCard({super.key, required this.daysLate});

  final int daysLate;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.alertBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.alertBorder, width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppColors.coral,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: AppSvgIcon(
                assetPath: 'assets/icons/triangle-alert.svg',
                color: AppColors.white,
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  height: 1.35,
                  color: AppColors.alertText,
                  fontWeight: FontWeight.w500,
                ),
                children: [
                  const TextSpan(text: 'Your period is '),
                  TextSpan(
                    text: '$daysLate days late',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.coralDark,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
