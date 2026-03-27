import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theme/app_colors.dart';
import 'add_post_photo_button.dart';

/// White card: anonymous label, body field, photo action.
class AddPostComposerCard extends StatelessWidget {
  const AddPostComposerCard({
    super.key,
    required this.controller,
    this.onPhoto,
    this.avatarEmoji = '🌸',
  });

  final TextEditingController controller;
  final VoidCallback? onPhoto;
  final String avatarEmoji;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: AppColors.faqShadow,
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(avatarEmoji, style: const TextStyle(fontSize: 22)),
              const SizedBox(width: 8),
              Text(
                'Posting as Anonymous',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.grayCaption,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            decoration: BoxDecoration(
              color: AppColors.composeFieldBg,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.composeFieldBorder, width: 1),
            ),
            child: TextField(
              controller: controller,
              minLines: 6,
              maxLines: 12,
              style: GoogleFonts.poppins(
                fontSize: 14,
                height: 1.45,
                color: AppColors.charcoal,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(16),
                hintText: 'Share what\'s on your mind...',
                hintStyle: GoogleFonts.poppins(
                  fontSize: 14,
                  color: AppColors.inputHint,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          AddPostPhotoButton(onPressed: onPhoto),
        ],
      ),
    );
  }
}
