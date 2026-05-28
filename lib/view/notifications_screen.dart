import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/spacing.dart';
import '../viewmodel/notification_provider.dart';
import '../components/common/notification_item.dart';
import '../components/common/loading_widget.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  String _activeFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final notificationState = ref.watch(notificationsProvider);
    final unreadCount = ref.watch(unreadCountProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          'Notifications',
          style: AppTextStyles.display.copyWith(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all_rounded, color: AppColors.primary),
            onPressed: () => ref.read(notificationsProvider.notifier).markAllAsRead(),
          ),
          if (unreadCount > 0)
            Center(
              child: Container(
                margin: const EdgeInsets.only(right: AppSpacing.lg),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$unreadCount New',
                  style: AppTextStyles.label.copyWith(color: AppColors.accent, fontWeight: FontWeight.w900),
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: AppSpacing.sm),
          // Filter Tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Row(
              children: ['All', 'Unread', 'Archive'].map((filter) {
                final isSelected = _activeFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: GestureDetector(
                    onTap: () => setState(() => _activeFilter = filter),
                    child: AnimatedContainer(
                      duration: 200.ms,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
                        boxShadow: isSelected
                            ? [BoxShadow(color: AppColors.primary.withOpacity(0.15), blurRadius: 8, offset: const Offset(0, 4))]
                            : [],
                      ),
                      child: Text(
                        filter,
                        style: AppTextStyles.label.copyWith(
                          color: isSelected ? Colors.white : Colors.black87,
                          fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Expanded(
            child: notificationState.isLoading
                ? const LoadingWidget()
                : _buildList(notificationState.notifications),
          ),
        ],
      ),
    );
  }

  Widget _buildList(List<dynamic> notifications) {
    final filtered = notifications.where((n) {
      if (_activeFilter == 'Unread') return !n.read;
      if (_activeFilter == 'Archive') return n.isArchived;
      return !n.isArchived;
    }).toList();

    if (filtered.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🔔', style: TextStyle(fontSize: 48)),
            const SizedBox(height: 16),
            Text('No notifications here', style: AppTextStyles.body.copyWith(color: AppColors.muted)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      physics: const BouncingScrollPhysics(),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final notif = filtered[index];
        return Dismissible(
          key: Key(notif.id),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            decoration: BoxDecoration(color: Colors.redAccent.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.archive_rounded, color: Colors.redAccent),
          ),
          onDismissed: (_) => ref.read(notificationsProvider.notifier).archiveNotification(notif.id),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GestureDetector(
              onTap: () => ref.read(notificationsProvider.notifier).markAsRead(notif.id),
              child: NotificationItem(
                title: notif.title,
                description: notif.message,
                time: notif.time,
                icon: _getIcon(notif.type),
                iconColor: _getColor(notif.type),
                isUnread: !notif.read,
                onDismiss: () {},
              ),
            ),
          ),
        ).animate().fadeIn(delay: (index * 30).ms);
      },
    );
  }

  IconData _getIcon(String type) {
    switch (type) {
      case 'application': return Icons.rocket_launch_rounded;
      case 'internship': return Icons.work_rounded;
      case 'learning': return Icons.school_rounded;
      case 'achievement': return Icons.emoji_events_rounded;
      default: return Icons.notifications_rounded;
    }
  }

  Color _getColor(String type) {
    switch (type) {
      case 'application': return AppColors.accent;
      case 'internship': return AppColors.secondary;
      case 'learning': return AppColors.warning;
      case 'achievement': return AppColors.success;
      default: return AppColors.muted;
    }
  }
}