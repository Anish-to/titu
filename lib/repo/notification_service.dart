import '../model/notification.dart';

class NotificationService {
  final List<Notification> _notifications = [
    Notification(
      id: '1',
      type: 'internship',
      title: 'Application Accepted',
      message: 'Google has reviewed and accepted your application for the Flutter Intern role!',
      time: 'Today at 10:30 AM',
      read: false,
    ),
    Notification(
      id: '2',
      type: 'xp',
      title: 'XP Reward Unlocked',
      message: 'You earned 250 XP for completing the Daily Challenge!',
      time: 'Today at 9:15 AM',
      read: false,
    ),
    Notification(
      id: '3',
      type: 'deadline',
      title: 'Upcoming Deadline',
      message: 'The application for Tesla AI Intern closes in 24 hours.',
      time: 'Yesterday at 6:00 PM',
      read: true,
    ),
    Notification(
      id: '4',
      type: 'announcement',
      title: 'New Feature Available',
      message: 'Check out the new Skills Progress dashboard in your profile.',
      time: 'Yesterday at 2:30 PM',
      read: true,
    ),
    Notification(
      id: '5',
      type: 'message',
      title: 'Message from Mentor',
      message: 'Hey Alex, your project structure looks great. Keep it up!',
      time: '2 days ago',
      read: true,
    ),
  ];

  Future<List<Notification>> getAllNotifications() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_notifications);
  }

  Future<List<Notification>> getUnreadNotifications() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _notifications.where((n) => !n.read).toList();
  }

  Future<void> markAsRead(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(read: true);
    }
  }

  Future<void> markAllAsRead() async {
    await Future.delayed(const Duration(milliseconds: 300));
    for (int i = 0; i < _notifications.length; i++) {
      _notifications[i] = _notifications[i].copyWith(read: true);
    }
  }

  Future<void> dismissNotification(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _notifications.removeWhere((n) => n.id == id);
  }

  int getUnreadCount() {
    return _notifications.where((n) => !n.read).length;
  }
}
