import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/app_colors.dart';
import '../app_svg_icon.dart';

/// “Photo” control with gallery icon (compose card footer).
class AddPostPhotoButton extends StatelessWidget {
  const AddPostPhotoButton({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.calendarButtonBg,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppSvgIcon(
                assetPath: 'assets/icons/image.svg',
                color: AppColors.postActionPink,
                size: 18,
              ),
              const SizedBox(width: 6),
              Text(
                'Photo',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.postActionPink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
