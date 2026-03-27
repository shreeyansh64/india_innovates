import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../widgets/consult_doctor_row_card.dart';
import '../widgets/header_circular_icon_button.dart';
import '../widgets/home_cycle_status_card.dart';
import '../widgets/pregnancy_tracking_card.dart';
import '../widgets/tips_of_day_section.dart';
import '../widgets/responsive_page_content.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsivePageContent(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: GoogleFonts.poppins(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: AppColors.charcoal,
                            height: 1.15,
                          ),
                          children: [
                            const TextSpan(text: 'Hey, '),
                            TextSpan(
                              text: 'Priya',
                              style: GoogleFonts.poppins(
                                fontSize: 26,
                                fontWeight: FontWeight.w700,
                                color: AppColors.greetingPink,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Your body speaks. We help you listen.',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: AppColors.subtitleGray,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Row(
                  children: [
                    HeaderCircularIconButton(
                      assetPath: 'assets/icons/bell.svg',
                      onPressed: () {},
                    ),
                    const SizedBox(width: 10),
                    HeaderCircularIconButton(
                      assetPath: 'assets/icons/settings.svg',
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 22),
            HomeCycleStatusCard(
              statusTitle: 'Late Period',
              dayLabel: 'Day 20',
              subtitle: 'Late 2+ weeks; consider consulting a doctor',
              onLogSymptoms: () {},
              onLogPeriods: () {},
            ),
            const SizedBox(height: 24),
            TipsOfDaySection(onSeeAll: () {}),
            const SizedBox(height: 8),
            PregnancyTrackingCard(
              onPregnant: () {},
              onDontTrack: () {},
              onChat: () {},
            ),
            const SizedBox(height: 18),
            ConsultDoctorRowCard(
              title: 'Consult Your Doctor',
              subtitle:
                  'Late period? Get personalized advice from a specialist',
              onTap: () {},
              onChevronTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
