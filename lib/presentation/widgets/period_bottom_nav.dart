import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import 'app_svg_icon.dart';

enum PeriodNavItem { home, periods, chatAi, community }

class PeriodBottomNav extends StatelessWidget {
  const PeriodBottomNav({super.key, required this.current, this.onSelect});

  final PeriodNavItem current;
  final ValueChanged<PeriodNavItem>? onSelect;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.navyNav,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 12, 8, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavTile(
                item: PeriodNavItem.home,
                label: 'Home',
                isActive: current == PeriodNavItem.home,
                onTap: () => onSelect?.call(PeriodNavItem.home),
              ),
              _NavTile(
                item: PeriodNavItem.periods,
                label: 'Periods',
                isActive: current == PeriodNavItem.periods,
                onTap: () => onSelect?.call(PeriodNavItem.periods),
              ),
              _NavTile(
                item: PeriodNavItem.chatAi,
                label: 'Chat AI',
                isActive: current == PeriodNavItem.chatAi,
                onTap: () => onSelect?.call(PeriodNavItem.chatAi),
              ),
              _NavTile(
                item: PeriodNavItem.community,
                label: 'Community',
                isActive: current == PeriodNavItem.community,
                onTap: () => onSelect?.call(PeriodNavItem.community),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.item,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final PeriodNavItem item;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final activeColor = AppColors.coral;
    final inactiveColor = AppColors.grayInactive;
    final color = isActive ? activeColor : inactiveColor;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _NavIcon(item: item, isActive: isActive, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavIcon extends StatelessWidget {
  const _NavIcon({
    required this.item,
    required this.isActive,
    required this.color,
  });

  final PeriodNavItem item;
  final bool isActive;
  final Color color;

  static const double _slot = 44;

  @override
  Widget build(BuildContext context) {
    switch (item) {
      case PeriodNavItem.home:
        return _wrap(
          AppSvgIcon(
            assetPath: 'assets/icons/home.svg',
            color: color,
            size: 22,
          ),
        );
      case PeriodNavItem.periods:
        if (!isActive) {
          return SizedBox(
            height: _slot,
            child: Center(
              child: AppSvgIcon(
                assetPath: 'assets/icons/droplet.svg',
                color: color,
                size: 24,
              ),
            ),
          );
        }
        return _wrap(
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              AppSvgIcon(
                assetPath: 'assets/icons/droplet.svg',
                color: color,
                size: 22,
              ),
              Positioned(
                right: 6,
                top: 6,
                child: AppSvgIcon(
                  assetPath: 'assets/icons/plus.svg',
                  color: color,
                  size: 10,
                ),
              ),
            ],
          ),
        );
      case PeriodNavItem.chatAi:
        return _wrap(
          AppSvgIcon(
            assetPath: 'assets/icons/star.svg',
            color: color,
            size: 22,
          ),
        );
      case PeriodNavItem.community:
        return _wrap(
          AppSvgIcon(
            assetPath: 'assets/icons/users.svg',
            color: color,
            size: 22,
          ),
        );
    }
  }

  Widget _wrap(Widget icon) {
    if (!isActive) {
      return SizedBox(
        height: _slot,
        child: Center(child: icon),
      );
    }
    return SizedBox(
      width: _slot,
      height: _slot,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: _slot,
            height: _slot,
            decoration: BoxDecoration(
              color: AppColors.navActiveBg,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon,
        ],
      ),
    );
  }
}
