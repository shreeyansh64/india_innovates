import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../app_svg_icon.dart';

/// Top-right circular gradient FAB with white “+”.
class CommunityComposeFab extends StatelessWidget {
  const CommunityComposeFab({super.key, this.onPressed, this.size = 52});

  final VoidCallback? onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.coralHorizontal,
        boxShadow: [
          BoxShadow(
            color: AppColors.coral.withValues(alpha: 0.35),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: size,
            height: size,
            child: const Center(
              child: AppSvgIcon(
                assetPath: 'assets/icons/plus.svg',
                color: AppColors.white,
                size: 26,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
