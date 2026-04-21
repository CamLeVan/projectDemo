import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../models/notification_item.dart';

class NotificationService {
  NotificationService._internal();
  static final NotificationService instance = NotificationService._internal();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  /// In-app notification history for the NotificationsScreen
  final List<NotificationItem> _history = [];
  List<NotificationItem> get history => List.unmodifiable(_history);

  /// Android notification channel
  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'ecoshop_orders',
    'EcoShop Orders',
    description: 'Notifications for order updates from EcoShop',
    importance: Importance.high,
  );

  int _nextId = 0;

  /// Call once in main() before runApp()
  Future<void> initialize() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const initSettings = InitializationSettings(android: androidSettings);

    await _plugin.initialize(initSettings);

    // Create the notification channel on Android 8+
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);
  }

  /// Show a system notification and record it in history
  Future<void> showOrderSuccessNotification({
    String title = 'EcoShop',
    String body = 'Your order has been placed successfully!',
  }) async {
    final androidDetails = AndroidNotificationDetails(
      _channel.id,
      _channel.name,
      channelDescription: _channel.description,
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    final details = NotificationDetails(android: androidDetails);

    await _plugin.show(_nextId++, title, body, details);

    // Save to in-app history
    _history.insert(
      0,
      NotificationItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        description: body,
        timestamp: DateTime.now(),
      ),
    );
  }
}
