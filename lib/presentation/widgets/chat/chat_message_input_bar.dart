import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../app_svg_icon.dart';

/// Stadium input + pink send control (sits above bottom nav).
class ChatMessageInputBar extends StatelessWidget {
  const ChatMessageInputBar({
    super.key,
    this.controller,
    this.onSend,
    this.hintText = 'Ask me anything...',
  });

  final TextEditingController? controller;
  final VoidCallback? onSend;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.backgroundPink,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.pagePaddingX(context),
          8,
          AppSpacing.pagePaddingX(context),
          8,
        ),
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: AppSpacing.innerMaxWidth(context),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(999),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.only(
                left: 18,
                right: 6,
                top: 6,
                bottom: 6,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      minLines: 1,
                      maxLines: 4,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppColors.charcoal,
                      ),
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintText: hintText,
                        hintStyle: GoogleFonts.poppins(
                          fontSize: 14,
                          color: AppColors.inputHint,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Material(
                    color: AppColors.sakhiAccent,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      onTap: onSend,
                      borderRadius: BorderRadius.circular(12),
                      child: const SizedBox(
                        width: 44,
                        height: 44,
                        child: Center(
                          child: AppSvgIcon(
                            assetPath: 'assets/icons/send.svg',
                            color: AppColors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
