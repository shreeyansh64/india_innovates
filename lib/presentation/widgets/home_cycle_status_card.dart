import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

/// Dark navy cycle status block with dual CTAs (home screen).
class HomeCycleStatusCard extends StatelessWidget {
  const HomeCycleStatusCard({
    super.key,
    required this.statusTitle,
    required this.dayLabel,
    required this.subtitle,
    required this.onLogSymptoms,
    required this.onLogPeriods,
  });

  final String statusTitle;
  final String dayLabel;
  final String subtitle;
  final VoidCallback onLogSymptoms;
  final VoidCallback onLogPeriods;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
      decoration: BoxDecoration(
        color: AppColors.navyCard,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'CYCLE STATUS',
              style: GoogleFonts.poppins(
                fontSize: 11,
                letterSpacing: 1.1,
                fontWeight: FontWeight.w600,
                color: AppColors.cycleStatusLabel,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              statusTitle,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.white,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: Text(
              dayLabel,
              style: GoogleFonts.poppins(
                fontSize: 40,
                fontWeight: FontWeight.w700,
                height: 1.05,
                color: AppColors.white,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 12,
                height: 1.35,
                color: AppColors.statusSubtextLavender,
              ),
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: _GradientCta(
                  label: 'Log Symptoms',
                  onPressed: onLogSymptoms,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _OutlinedDarkCta(
                  label: 'Log Periods',
                  onPressed: onLogPeriods,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GradientCta extends StatelessWidget {
  const _GradientCta({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: AppColors.coralHorizontal,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Center(
              child: Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OutlinedDarkCta extends StatelessWidget {
  const _OutlinedDarkCta({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.logPeriodsButtonBg,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.logPeriodsButtonBorder,
              width: 1,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
