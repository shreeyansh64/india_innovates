import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'app_svg_icon.dart';

/// Circular light-pink header action (notification, settings, etc.).
class HeaderCircularIconButton extends StatelessWidget {
  const HeaderCircularIconButton({
    super.key,
    required this.assetPath,
    required this.onPressed,
    this.iconColor = AppColors.coral,
    this.size = 48,
    this.iconSize = 22,
  });

  final String assetPath;
  final VoidCallback onPressed;
  final Color iconColor;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.calendarButtonBg,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: size,
          height: size,
          child: Center(
            child: AppSvgIcon(
              assetPath: assetPath,
              color: iconColor,
              size: iconSize,
            ),
          ),
        ),
      ),
    );
  }
}
