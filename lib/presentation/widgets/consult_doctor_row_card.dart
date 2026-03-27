import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import 'app_svg_icon.dart';

/// Single-row “consult doctor” promo with trailing chevron.
class ConsultDoctorRowCard extends StatelessWidget {
  const ConsultDoctorRowCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.onChevronTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final VoidCallback? onChevronTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.navyCard,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: const BoxDecoration(
                  color: AppColors.coral,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: AppSvgIcon(
                    assetPath: 'assets/icons/stethoscope.svg',
                    color: AppColors.white,
                    size: 24,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        height: 1.25,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        height: 1.35,
                        color: AppColors.medicalBody,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Material(
                color: AppColors.doctorChevronBg,
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: onChevronTap ?? onTap,
                  customBorder: const CircleBorder(),
                  child: const SizedBox(
                    width: 44,
                    height: 44,
                    child: Center(
                      child: AppSvgIcon(
                        assetPath: 'assets/icons/chevron-right.svg',
                        color: AppColors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
