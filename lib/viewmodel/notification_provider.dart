import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/notification.dart';
import '../repo/notification_service.dart';

class NotificationState {
  final List<Notification> notifications;
  final bool isLoading;

  NotificationState({this.notifications = const [], this.isLoading = false});

  NotificationState copyWith({List<Notification>? notifications, bool? isLoading}) {
    return NotificationState(
      notifications: notifications ?? this.notifications,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class NotificationNotifier extends StateNotifier<NotificationState> {
  final NotificationService _service;

  NotificationNotifier(this._service) : super(NotificationState()) {
    loadNotifications();
  }

  Future<void> loadNotifications() async {
    state = state.copyWith(isLoading: true);
    final list = await _service.getAllNotifications();
    state = state.copyWith(notifications: list, isLoading: false);
  }

  void markAsRead(String id) {
    state = state.copyWith(
      notifications: [
        for (final n in state.notifications)
          if (n.id == id) n.copyWith(read: true) else n,
      ],
    );
  }

  void markAllAsRead() {
    state = state.copyWith(
      notifications: [
        for (final n in state.notifications) n.copyWith(read: true),
      ],
    );
  }

  void archiveNotification(String id) {
    state = state.copyWith(
      notifications: [
        for (final n in state.notifications)
          if (n.id == id) n.copyWith(isArchived: true) else n,
      ],
    );
  }

  void unarchiveNotification(String id) {
    state = state.copyWith(
      notifications: [
        for (final n in state.notifications)
          if (n.id == id) n.copyWith(isArchived: false) else n,
      ],
    );
  }
}

final notificationServiceProvider = Provider((ref) => NotificationService());

final notificationsProvider = StateNotifierProvider<NotificationNotifier, NotificationState>((ref) {
  return NotificationNotifier(ref.watch(notificationServiceProvider));
});

final unreadCountProvider = Provider<int>((ref) {
  final state = ref.watch(notificationsProvider);
  return state.notifications.where((n) => !n.read && !n.isArchived).length;
});
