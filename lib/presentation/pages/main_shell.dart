import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/period_bottom_nav.dart';
import 'home_page.dart';
import 'period_tracker_page.dart';
import 'chat_ai_page.dart';
import 'community_page.dart';

/// Hosts primary tabs and shared bottom navigation.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  PeriodNavItem _current = PeriodNavItem.home;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundPink,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: IndexedStack(
                index: _current.index,
                sizing: StackFit.expand,
                children: const [
                  HomePage(),
                  PeriodTrackerPage(),
                  ChatAiPage(),
                  CommunityPage(),
                ],
              ),
            ),
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),
              child: PeriodBottomNav(
                current: _current,
                onSelect: (item) => setState(() => _current = item),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
