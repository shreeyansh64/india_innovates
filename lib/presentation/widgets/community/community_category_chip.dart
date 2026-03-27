import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/app_colors.dart';

/// Filter pill: gradient when [selected], outline otherwise.
class CommunityCategoryChip extends StatelessWidget {
  const CommunityCategoryChip({
    super.key,
    required this.label,
    required this.selected,
    this.onTap,
    this.unselectedBorderColor,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  /// When set, used for the unselected outline (e.g. pink border on compose).
  final Color? unselectedBorderColor;

  @override
  Widget build(BuildContext context) {
    final borderColor = unselectedBorderColor ?? AppColors.chipBorder;
    final child = Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        gradient: selected ? AppColors.coralHorizontal : null,
        color: selected ? null : AppColors.white,
        border: selected ? null : Border.all(color: borderColor, width: 1),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: selected ? AppColors.white : AppColors.grayCaption,
        ),
      ),
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: child,
      ),
    );
  }
}
