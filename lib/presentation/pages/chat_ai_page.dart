import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../widgets/app_svg_icon.dart';
import '../widgets/chat/category_filter_chip.dart';
import '../widgets/chat/chat_ai_hero_card.dart';
import '../widgets/chat/chat_message_input_bar.dart';
import '../widgets/chat/faq_question_tile.dart';
import '../widgets/chat/sakhi_chat_header.dart';
import '../widgets/responsive_page_content.dart';

/// Sakhi AI assistant — chat home with categories & FAQ.
class ChatAiPage extends StatelessWidget {
  const ChatAiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final faqs = _faqTiles();
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: ResponsivePageContent(
              bottom: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SakhiChatHeader(),
                  const SizedBox(height: 22),
                  const ChatAiHeroCard(),
                  const SizedBox(height: 18),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        CategoryFilterChip(
                          label: 'Period Health',
                          leading: const AppSvgIcon(
                            assetPath: 'assets/icons/droplet.svg',
                            color: AppColors.legendPeriod,
                            size: 20,
                          ),
                          onTap: () {},
                        ),
                        const SizedBox(width: 10),
                        CategoryFilterChip(
                          label: 'Pregnancy',
                          leading: const Text(
                            '🤰',
                            style: TextStyle(fontSize: 20),
                          ),
                          onTap: () {},
                        ),
                        const SizedBox(width: 10),
                        CategoryFilterChip(
                          label: 'Hormones',
                          leading: const AppSvgIcon(
                            assetPath: 'assets/icons/zap.svg',
                            color: AppColors.hormonesYellow,
                            size: 20,
                          ),
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    'Frequently Asked',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.charcoal,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ..._withSeparators(faqs, const SizedBox(height: 10)),
                ],
              ),
            ),
          ),
        ),
        ChatMessageInputBar(onSend: () {}),
      ],
    );
  }

  List<Widget> _faqTiles() {
    return [
      FaqQuestionTile(
        question: 'Why is my period late?',
        leading: FaqIconBadge(
          background: AppColors.legendPeriod.withValues(alpha: 0.2),
          child: const AppSvgIcon(
            assetPath: 'assets/icons/droplet.svg',
            color: AppColors.legendPeriod,
            size: 20,
          ),
        ),
        onTap: () {},
      ),
      FaqQuestionTile(
        question: 'How to manage PCOS naturally?',
        leading: FaqIconBadge(
          background: AppColors.pcosGreen.withValues(alpha: 0.18),
          child: const AppSvgIcon(
            assetPath: 'assets/icons/leaf.svg',
            color: AppColors.pcosGreen,
            size: 20,
          ),
        ),
        onTap: () {},
      ),
      FaqQuestionTile(
        question: 'Is it normal to have cramps before periods?',
        leading: FaqIconBadge(
          background: AppColors.hormonesYellow.withValues(alpha: 0.22),
          child: const AppSvgIcon(
            assetPath: 'assets/icons/pill.svg',
            color: AppColors.charcoal,
            size: 20,
          ),
        ),
        onTap: () {},
      ),
      FaqQuestionTile(
        question: 'What are early signs of pregnancy?',
        leading: FaqIconBadge(
          background: AppColors.calendarButtonBg,
          child: const AppSvgIcon(
            assetPath: 'assets/icons/baby.svg',
            color: AppColors.sakhiAccent,
            size: 20,
          ),
        ),
        onTap: () {},
      ),
      FaqQuestionTile(
        question: 'How to track ovulation?',
        leading: FaqIconBadge(
          background: AppColors.calendarButtonBg,
          child: const AppSvgIcon(
            assetPath: 'assets/icons/calendar.svg',
            color: AppColors.sakhiAccent,
            size: 20,
          ),
        ),
        onTap: () {},
      ),
      FaqQuestionTile(
        question: 'Why do I feel bloated before my period?',
        leading: FaqIconBadge(
          background: AppColors.calendarButtonBg,
          child: const Text('😟', style: TextStyle(fontSize: 22)),
        ),
        onTap: () {},
      ),
    ];
  }

  List<Widget> _withSeparators(List<Widget> items, Widget separator) {
    final out = <Widget>[];
    for (var i = 0; i < items.length; i++) {
      out.add(items[i]);
      if (i < items.length - 1) {
        out.add(separator);
      }
    }
    return out;
  }
}
