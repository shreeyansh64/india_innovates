import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

class CycleAnalysisSection extends StatelessWidget {
  const CycleAnalysisSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Cycle Analysis',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.charcoal,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
          decoration: BoxDecoration(
            color: AppColors.analysisCardBg,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _legendRow(
                left: _LegendDot(
                  color: AppColors.legendPeriod,
                  title: 'Period',
                  subtitle: 'Day 1-5',
                ),
                right: _LegendDot(
                  color: AppColors.legendFollicular,
                  title: 'Follicular',
                  subtitle: 'Day 6-13',
                ),
              ),
              const SizedBox(height: 14),
              _legendRow(
                left: _LegendDot(
                  color: AppColors.legendFertile,
                  title: 'Fertile',
                  subtitle: 'Day 14-16',
                ),
                right: _LegendDot(
                  color: AppColors.legendLuteal,
                  title: 'Luteal',
                  subtitle: 'Day 17-28',
                ),
              ),
              const SizedBox(height: 20),
              Text(
                '28-Day Cycle Overview',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.grayCaption,
                ),
              ),
              const SizedBox(height: 10),
              const _CyclePhaseBar(),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Day 1',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: AppColors.grayCaption,
                    ),
                  ),
                  Text(
                    'Day 14',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: AppColors.grayCaption,
                    ),
                  ),
                  Text(
                    'Day 28',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: AppColors.grayCaption,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _legendRow({required Widget left, required Widget right}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: left),
        Expanded(child: right),
      ],
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({
    required this.color,
    required this.title,
    required this.subtitle,
  });

  final Color color;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 10,
          height: 10,
          margin: const EdgeInsets.only(top: 4),
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.charcoal,
                ),
              ),
              Text(
                subtitle,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: AppColors.grayCaption,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Segments: Period 5, Follicular 8, Fertile 3, Luteal 12 (sum 28).
class _CyclePhaseBar extends StatelessWidget {
  const _CyclePhaseBar();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        height: 10,
        child: Row(
          children: const [
            Expanded(flex: 5, child: ColoredBox(color: AppColors.legendPeriod)),
            Expanded(
              flex: 8,
              child: ColoredBox(color: AppColors.legendFollicular),
            ),
            Expanded(
              flex: 3,
              child: ColoredBox(color: AppColors.legendFertile),
            ),
            Expanded(
              flex: 12,
              child: ColoredBox(color: AppColors.legendLuteal),
            ),
          ],
        ),
      ),
    );
  }
}
