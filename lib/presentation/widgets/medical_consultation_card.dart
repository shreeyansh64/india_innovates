import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import 'app_svg_icon.dart';

class MedicalConsultationCard extends StatelessWidget {
  const MedicalConsultationCard({
    super.key,
    required this.delayDaysThreshold,
    this.onFindDoctor,
  });

  final int delayDaysThreshold;
  final VoidCallback? onFindDoctor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.navyCard,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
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
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  'Medical Consultation Needed',
                  style: GoogleFonts.poppins(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'A period delay of $delayDaysThreshold+ days may indicate hormonal '
            'changes, stress, or other health factors. We recommend consulting '
            'a gynecologist for proper guidance.',
            style: GoogleFonts.poppins(
              fontSize: 13,
              height: 1.45,
              color: AppColors.medicalBody,
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: onFindDoctor,
            child: Text(
              'Find a Doctor >',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.coral,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
