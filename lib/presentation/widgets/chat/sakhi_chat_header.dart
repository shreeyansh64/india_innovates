import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/app_colors.dart';
import '../app_svg_icon.dart';

/// Top branding row: Sakhi logo, title, subtitle.
class SakhiChatHeader extends StatelessWidget {
  const SakhiChatHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: const BoxDecoration(
            color: AppColors.sakhiAccent,
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: AppSvgIcon(
              assetPath: 'assets/icons/star.svg',
              color: AppColors.white,
              size: 26,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sakhi',
                style: GoogleFonts.poppins(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                  color: AppColors.charcoal,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Your personal health assistant',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  height: 1.35,
                  color: AppColors.subtitleGray,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
