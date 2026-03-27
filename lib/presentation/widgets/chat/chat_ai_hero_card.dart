import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/app_colors.dart';
import '../app_svg_icon.dart';

/// Dark navy “Ask me anything” hero block.
class ChatAiHeroCard extends StatelessWidget {
  const ChatAiHeroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
      decoration: BoxDecoration(
        color: AppColors.chatHeroNavy,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        children: [
          const AppSvgIcon(
            assetPath: 'assets/icons/bot.svg',
            color: AppColors.sakhiAccent,
            size: 44,
          ),
          const SizedBox(height: 16),
          Text(
            'Ask me anything about your health',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              height: 1.25,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Powered by AI',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.medicalBody,
            ),
          ),
        ],
      ),
    );
  }
}
