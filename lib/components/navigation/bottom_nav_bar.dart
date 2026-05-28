import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'dart:ui';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/spacing.dart';
import '../../viewmodel/screen_state_provider.dart';

class BottomNavBar extends StatelessWidget {
  final MainScreen currentScreen;
  final Function(MainScreen) onScreenChanged;
  final int unreadCount;

  const BottomNavBar({
    super.key,
    required this.currentScreen,
    required this.onScreenChanged,
    this.unreadCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 30), // Elevated Floating Position
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 1. NEON UNDER-GLOW (The "Awe" Factor)
          Positioned(
            bottom: 10,
            left: 40,
            right: 40,
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(0.3),
                    blurRadius: 40,
                    spreadRadius: 10,
                  ),
                ],
              ),
            ),
          ),

          // 2. GLASSMORPHIC MAIN SHELL
          ClipRRect(
            borderRadius: BorderRadius.circular(35),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1), // Ultra-translucent
                  borderRadius: BorderRadius.circular(35),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 1.5,
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withOpacity(0.25),
                      Colors.white.withOpacity(0.05),
                    ],
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _NavItem(
                      icon: Icons.grid_view_rounded,
                      label: 'Home',
                      isActive: currentScreen == MainScreen.home,
                      onTap: () {
                        context.go('/home');
                        onScreenChanged(MainScreen.home);
                      },
                    ),
                    _NavItem(
                      icon: Icons.explore_rounded,
                      label: 'Explore',
                      isActive: currentScreen == MainScreen.internships,
                      onTap: () {
                        context.go('/internships');
                        onScreenChanged(MainScreen.internships);
                      },
                    ),
                    _NavItem(
                      icon: Icons.auto_awesome_rounded,
                      label: 'Skills',
                      isActive: currentScreen == MainScreen.skills,
                      onTap: () {
                        context.go('/skills');
                        onScreenChanged(MainScreen.skills);
                      },
                    ),
                    _NavItem(
                      icon: Icons.notifications_active_rounded,
                      label: 'Inbox',
                      isActive: currentScreen == MainScreen.notifications,
                      onTap: () {
                        context.go('/notifications');
                        onScreenChanged(MainScreen.notifications);
                      },
                      badge: unreadCount > 0 ? unreadCount : null,
                    ),
                    _NavItem(
                      icon: Icons.person_rounded,
                      label: 'Profile',
                      isActive: currentScreen == MainScreen.profile,
                      onTap: () {
                        context.go('/profile');
                        onScreenChanged(MainScreen.profile);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate().slideY(begin: 1, end: 0, duration: 1.seconds, curve: Curves.elasticOut);
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final int? badge;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              // 3. MAGNETIC LIFT ANIMATION
              AnimatedContainer(
                duration: 400.ms,
                padding: EdgeInsets.all(isActive ? 12 : 8),
                decoration: BoxDecoration(
                  gradient: isActive
                      ? LinearGradient(colors: AppColors.accentGradient)
                      : null,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: isActive ? [
                    BoxShadow(
                      color: AppColors.accent.withOpacity(0.4),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    )
                  ] : [],
                ),
                child: Icon(
                  icon,
                  color: isActive ? Colors.white : Colors.black45,
                  size: isActive ? 28 : 24,
                ),
              ),
              if (badge != null)
                Positioned(
                  right: -5,
                  top: -5,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                    ),
                    child: Text(
                      badge.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          // 4. SMART LABEL REVEAL
          AnimatedOpacity(
            duration: 300.ms,
            opacity: isActive ? 1 : 0,
            child: Text(
              label,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.primary,
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}