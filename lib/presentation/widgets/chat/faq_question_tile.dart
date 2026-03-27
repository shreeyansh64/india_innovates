import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/app_colors.dart';
import '../app_svg_icon.dart';

/// White FAQ row with leading visual, question, chevron.
class FaqQuestionTile extends StatelessWidget {
  const FaqQuestionTile({
    super.key,
    required this.question,
    required this.leading,
    this.onTap,
  });

  final String question;
  final Widget leading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(16),
      elevation: 0,
      shadowColor: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: AppColors.white,
            boxShadow: [
              BoxShadow(
                color: AppColors.faqShadow,
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                leading,
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    question,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      height: 1.35,
                      color: AppColors.charcoal,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const AppSvgIcon(
                  assetPath: 'assets/icons/chevron-right.svg',
                  color: AppColors.grayInactive,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Small circular badge wrapping an icon (FAQ leading).
class FaqIconBadge extends StatelessWidget {
  const FaqIconBadge({
    super.key,
    required this.background,
    required this.child,
    this.size = 40,
  });

  final Color background;
  final Widget child;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: Center(child: child),
    );
  }
}
