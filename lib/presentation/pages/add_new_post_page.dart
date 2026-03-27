import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../widgets/community/add_post_composer_card.dart';
import '../widgets/community/add_post_dismiss_button.dart';
import '../widgets/community/add_post_submit_button.dart';
import '../widgets/community/community_category_chip.dart';
import '../widgets/community/community_privacy_banner.dart';
import '../widgets/responsive_page_content.dart';

/// Compose flow: anonymous post body, topic chips, submit.
class AddNewPostPage extends StatefulWidget {
  const AddNewPostPage({super.key});

  @override
  State<AddNewPostPage> createState() => _AddNewPostPageState();
}

class _AddNewPostPageState extends State<AddNewPostPage> {
  static const _topics = ['Periods', 'PCOS', 'Pregnancy', 'Tips'];

  final TextEditingController _body = TextEditingController();
  int _topicIndex = 0;

  @override
  void dispose() {
    _body.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.composeBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsivePageContent(
            bottom: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Add A New Post',
                            style: GoogleFonts.poppins(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: AppColors.charcoal,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Safe & anonymous • Share freely',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              height: 1.35,
                              color: AppColors.subtitleGray,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    const AddPostDismissButton(),
                  ],
                ),
                const SizedBox(height: 18),
                const CommunityPrivacyBanner(),
                const SizedBox(height: 18),
                AddPostComposerCard(controller: _body, onPhoto: () {}),
                const SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(_topics.length, (i) {
                      return Padding(
                        padding: EdgeInsets.only(
                          right: i == _topics.length - 1 ? 0 : 10,
                        ),
                        child: CommunityCategoryChip(
                          label: _topics[i],
                          selected: _topicIndex == i,
                          unselectedBorderColor: AppColors.topicChipPinkBorder,
                          onTap: () => setState(() => _topicIndex = i),
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 22),
                AddPostSubmitButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
