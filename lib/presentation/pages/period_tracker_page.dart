import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../widgets/cycle_analysis_section.dart';
import '../widgets/cycle_status_hero_card.dart';
import '../widgets/gradient_primary_button.dart';
import '../widgets/late_period_alert_card.dart';
import '../widgets/medical_consultation_card.dart';
import '../widgets/period_calendar_strip.dart';
import '../widgets/app_svg_icon.dart';
import '../widgets/responsive_page_content.dart';

class PeriodTrackerPage extends StatefulWidget {
  const PeriodTrackerPage({super.key});

  @override
  State<PeriodTrackerPage> createState() => _PeriodTrackerPageState();
}

class _PeriodTrackerPageState extends State<PeriodTrackerPage> {
  static const int _daysLate = 20;

  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime(2026, 3, 25);
  }

  List<CalendarDayItem> get _weekDays => [
    CalendarDayItem(
      weekdayLabel: 'Mon',
      dayNumber: 23,
      date: DateTime(2026, 3, 23),
    ),
    CalendarDayItem(
      weekdayLabel: 'Tue',
      dayNumber: 24,
      date: DateTime(2026, 3, 24),
    ),
    CalendarDayItem(
      weekdayLabel: 'Wed',
      dayNumber: 25,
      date: DateTime(2026, 3, 25),
    ),
    CalendarDayItem(
      weekdayLabel: 'Thu',
      dayNumber: 26,
      date: DateTime(2026, 3, 26),
    ),
    CalendarDayItem(
      weekdayLabel: 'Fri',
      dayNumber: 27,
      date: DateTime(2026, 3, 27),
    ),
    CalendarDayItem(
      weekdayLabel: 'Sat',
      dayNumber: 28,
      date: DateTime(2026, 3, 28),
    ),
    CalendarDayItem(
      weekdayLabel: 'Sun',
      dayNumber: 29,
      date: DateTime(2026, 3, 29),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ResponsivePageContent(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HeaderRow(monthLabel: 'March 2026', onCalendarTap: () {}),
            const SizedBox(height: 16),
            PeriodCalendarStrip(
              days: _weekDays,
              selectedDate: _selectedDate,
              onDaySelected: (d) => setState(() => _selectedDate = d),
            ),
            const SizedBox(height: 18),
            LatePeriodAlertCard(daysLate: _daysLate),
            const SizedBox(height: 16),
            CycleStatusHeroCard(
              statusLabel: 'Late Period',
              dayLabel: 'Day $_daysLate',
              onLogPeriods: () {},
            ),
            const SizedBox(height: 22),
            const CycleAnalysisSection(),
            const SizedBox(height: 20),
            GradientPrimaryButton(
              label: 'Log Previous Cycle',
              leading: Text(
                '+',
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                  height: 1,
                ),
              ),
              onPressed: () {},
            ),
            const SizedBox(height: 20),
            MedicalConsultationCard(
              delayDaysThreshold: _daysLate,
              onFindDoctor: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow({required this.monthLabel, required this.onCalendarTap});

  final String monthLabel;
  final VoidCallback onCalendarTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          monthLabel,
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.charcoal,
          ),
        ),
        Material(
          color: AppColors.calendarButtonBg,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            onTap: onCalendarTap,
            borderRadius: BorderRadius.circular(12),
            child: const SizedBox(
              width: 44,
              height: 44,
              child: Center(
                child: AppSvgIcon(
                  assetPath: 'assets/icons/calendar.svg',
                  color: AppColors.coral,
                  size: 22,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
