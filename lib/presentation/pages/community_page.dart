import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../widgets/community/community_category_chip.dart';
import '../widgets/community/community_compose_fab.dart';
import '../widgets/community/community_post_card.dart';
import '../widgets/community/community_privacy_banner.dart';
import '../widgets/responsive_page_content.dart';
import 'add_new_post_page.dart';

class _PostData {
  const _PostData({
    required this.avatarEmoji,
    required this.avatarBg,
    required this.displayName,
    required this.timeAgo,
    required this.category,
    required this.body,
    required this.likeCount,
    required this.commentCount,
  });

  final String avatarEmoji;
  final Color avatarBg;
  final String displayName;
  final String timeAgo;
  final String category;
  final String body;
  final int likeCount;
  final int commentCount;
}

/// Community feed: filters, anonymous posts, compose FAB.
class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {
  static const _filters = ['All', 'Periods', 'PCOS', 'Pregnancy', 'Tips'];

  int _selectedFilter = 0;

  final List<_PostData> _allPosts = const [
    _PostData(
      avatarEmoji: '🌸',
      avatarBg: Color(0xFFFFE5EE),
      displayName: 'Anonymous Blossom',
      timeAgo: '2h ago',
      category: 'Periods',
      body:
          'Has anyone else noticed their cycle getting shorter after stress? Not sure if I should worry 😟',
      likeCount: 24,
      commentCount: 8,
    ),
    _PostData(
      avatarEmoji: '🌻',
      avatarBg: Color(0xFFFFF4D6),
      displayName: 'Anonymous Sunflower',
      timeAgo: '4h ago',
      category: 'PCOS',
      body:
          'How do you manage PCOS symptoms day to day? Looking for gentle lifestyle tips that actually helped you.',
      likeCount: 56,
      commentCount: 19,
    ),
    _PostData(
      avatarEmoji: '🌹',
      avatarBg: Color(0xFFFFE4EC),
      displayName: 'Anonymous Rose',
      timeAgo: '6h ago',
      category: 'Tips',
      body: 'Reminder: you are not alone in this. Small steps still count. 💛',
      likeCount: 132,
      commentCount: 41,
    ),
    _PostData(
      avatarEmoji: '💜',
      avatarBg: Color(0xFFF0E8FF),
      displayName: 'Anonymous Violet',
      timeAgo: '1d ago',
      category: 'Pregnancy',
      body:
          'What were your earliest pregnancy signs? Trying not to spiral but would love to hear experiences.',
      likeCount: 89,
      commentCount: 27,
    ),
  ];

  final Set<int> _likedIndices = {};

  List<_PostData> get _visiblePosts {
    final tag = _filters[_selectedFilter];
    if (tag == 'All') return _allPosts;
    return _allPosts.where((p) => p.category == tag).toList();
  }

  @override
  Widget build(BuildContext context) {
    final posts = _visiblePosts;
    return SingleChildScrollView(
      child: ResponsivePageContent(
        bottom: 16,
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
                        'Community',
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: AppColors.charcoal,
                          height: 1.1,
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
                CommunityComposeFab(
                  onPressed: () {
                    Navigator.of(context).push<void>(
                      MaterialPageRoute<void>(
                        builder: (context) => const AddNewPostPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 18),
            const CommunityPrivacyBanner(),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(_filters.length, (i) {
                  return Padding(
                    padding: EdgeInsets.only(
                      right: i == _filters.length - 1 ? 0 : 10,
                    ),
                    child: CommunityCategoryChip(
                      label: _filters[i],
                      selected: _selectedFilter == i,
                      onTap: () => setState(() => _selectedFilter = i),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),
            ..._expandPosts(posts),
          ],
        ),
      ),
    );
  }

  List<Widget> _expandPosts(List<_PostData> posts) {
    final out = <Widget>[];
    for (var i = 0; i < posts.length; i++) {
      final p = posts[i];
      final globalIndex = _allPosts.indexOf(p);
      final liked = _likedIndices.contains(globalIndex);
      out.add(
        CommunityPostCard(
          avatarEmoji: p.avatarEmoji,
          avatarBg: p.avatarBg,
          displayName: p.displayName,
          timeAgo: p.timeAgo,
          categoryLabel: p.category,
          body: p.body,
          likeCount: p.likeCount + (liked ? 1 : 0),
          commentCount: p.commentCount,
          liked: liked,
          onLike: () {
            setState(() {
              if (_likedIndices.contains(globalIndex)) {
                _likedIndices.remove(globalIndex);
              } else {
                _likedIndices.add(globalIndex);
              }
            });
          },
          onComment: () {},
        ),
      );
      if (i < posts.length - 1) {
        out.add(const SizedBox(height: 12));
      }
    }
    return out;
  }
}
