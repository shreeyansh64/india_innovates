import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import 'tip_gradient_card.dart';

class TipsOfDaySection extends StatelessWidget {
  const TipsOfDaySection({super.key, this.onSeeAll});

  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Tips of the day',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.charcoal,
              ),
            ),
            TextButton(
              onPressed: onSeeAll,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.greetingPink,
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                'See all',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 200,
          child: ListView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            children: [
              TipGradientCard(
                leading: const Text('✨', style: TextStyle(fontSize: 26)),
                title: 'Gentle Skin Care',
                body:
                    'Use mild cleansers during your luteal phase for sensitive skin',
              ),
              const SizedBox(width: 14),
              TipGradientCard(
                leading: const Text('💧', style: TextStyle(fontSize: 26)),
                title: 'Stay Hydrated',
                body: 'Drink water regularly to support your body this week.',
                width: 260,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
