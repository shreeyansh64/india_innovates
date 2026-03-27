import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/app_colors.dart';
import '../app_svg_icon.dart';

/// Light pink bordered banner explaining anonymous posting.
class CommunityPrivacyBanner extends StatelessWidget {
  const CommunityPrivacyBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.privacyBannerBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.privacyBannerBorder, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppSvgIcon(
            assetPath: 'assets/icons/shield.svg',
            color: AppColors.privacyIcon,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'All posts are anonymous. Your identity is always protected.',
              style: GoogleFonts.poppins(
                fontSize: 13,
                height: 1.4,
                fontWeight: FontWeight.w500,
                color: AppColors.privacyText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
