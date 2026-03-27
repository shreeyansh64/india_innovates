import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../app_svg_icon.dart';

/// Circular pink close control (top-right on compose screen).
class AddPostDismissButton extends StatelessWidget {
  const AddPostDismissButton({super.key, this.onPressed, this.size = 44});

  final VoidCallback? onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.postActionPink,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed ?? () => Navigator.of(context).maybePop(),
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: size,
          height: size,
          child: const Center(
            child: AppSvgIcon(
              assetPath: 'assets/icons/x.svg',
              color: AppColors.white,
              size: 22,
            ),
          ),
        ),
      ),
    );
  }
}
