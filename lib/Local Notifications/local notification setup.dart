import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class Notifications {
  void Function(NotificationResponse)? onDidReceiveNotificationResponse;
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  Notifications({this.onDidReceiveNotificationResponse});

  Future<void> initNotifications() async {
    // 🔹 Initialize plugin for Android
    const AndroidInitializationSettings androidInitializationSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    final InitializationSettings initializationSettings =
    InitializationSettings(android: androidInitializationSettings);

    // 🔹 Initialize plugin with callback
    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: onDidReceiveNotificationResponse,
    );

    final   timeZoneName = await FlutterTimezone.getLocalTimezone();
    print("Timezone: $timeZoneName");
    // final tz.Location location = tz.getLocation(timeZoneName);
    // tz.setLocalLocation(location);
  }

  // 🔹 Schedule Notification
  Future<void> scheduleNotification({
    required String title,
    required String body,
    required DateTime scheduledDate,
    String? payload,
  }) async {
    const AndroidNotificationDetails androidNotificationDetails =
    AndroidNotificationDetails(
      'scheduled_channel',
      'Scheduled Notifications',
      channelDescription: 'Used for scheduled notifications',
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails notificationDetails =
    NotificationDetails(android: androidNotificationDetails);

    // 🔹 Convert to timezone-aware time
    final tz.TZDateTime tzScheduled =
    tz.TZDateTime.from(scheduledDate, tz.local);

    // 🔹 Schedule the notification
    await flutterLocalNotificationsPlugin.zonedSchedule(
      0, // notification id
      title,
      body,
      tzScheduled,
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
      payload: payload,
    );
  }

  // 🔹 Show Instant Notification
  void showNotification({
    required String body,
    required String title,
    String? payload,
  }) async {
    const AndroidNotificationDetails androidNotificationDetails =
    AndroidNotificationDetails(
      'basic_channel',
      'General Notifications',
      channelDescription: 'Used for general app notifications',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
      enableVibration: true,
      enableLights: true,
      category: AndroidNotificationCategory.social,
    );

    const NotificationDetails notificationDetails =
    NotificationDetails(android: androidNotificationDetails);

    await flutterLocalNotificationsPlugin.show(
      0,
      title,
      body,
      notificationDetails,
      payload: payload,
    );
  }
}
