import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

class CalendarDayItem {
  const CalendarDayItem({
    required this.weekdayLabel,
    required this.dayNumber,
    required this.date,
  });

  final String weekdayLabel;
  final int dayNumber;
  final DateTime date;
}

class PeriodCalendarStrip extends StatelessWidget {
  const PeriodCalendarStrip({
    super.key,
    required this.days,
    required this.selectedDate,
    this.onDaySelected,
  });

  final List<CalendarDayItem> days;
  final DateTime selectedDate;
  final ValueChanged<DateTime>? onDaySelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 88,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        separatorBuilder: (context, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final item = days[index];
          final isSelected = _sameDay(item.date, selectedDate);
          return GestureDetector(
            onTap: () => onDaySelected?.call(item.date),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 52,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                gradient: isSelected ? AppColors.coralHorizontal : null,
                color: isSelected ? null : Colors.transparent,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item.weekdayLabel,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isSelected
                          ? AppColors.white
                          : AppColors.grayInactive,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${item.dayNumber}',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? AppColors.white : AppColors.charcoal,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  bool _sameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
