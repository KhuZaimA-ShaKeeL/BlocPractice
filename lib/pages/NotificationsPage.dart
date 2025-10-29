import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

import '../Local Notifications/local notification setup.dart';
import 'Batterypercentage.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  late Notifications notifications;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getNotficationPermsion();
    notifications = Notifications(
        onDidReceiveNotificationResponse: onDidReceiveNotificationResponse);
    notifications.initNotifications();
  }

  _getNotficationPermsion() async {
    if (await Permission.notification.isDenied) {
      Permission.notification.request();
    } else if (await Permission.notification.isPermanentlyDenied) {
      openAppSettings();
    }
  }

  void onDidReceiveNotificationResponse(
      NotificationResponse notificationResponse,) async {
    final String? payload = notificationResponse.payload;
    if (notificationResponse.payload != null) {
      print('notification payload: $payload');
    }
    print(payload);
    if (payload == "Batter_Page_using_payload") {
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => BatteryPercentage(),));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notifications")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () {
              notifications.showNotification(
                body: "Hi thats my first notification",
                title: "Notification Title",
                payload: "Batter_Page_using_payload",
              );
            },
            child: Text("Get Notification"),
          ),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: () {
            notifications.scheduleNotification(
                body: "Hi thats my first notification",
                title: "Notification Title",
                scheduledDate: DateTime.now().add(Duration(seconds: 5)),
                payload: "Batter_Page_using_payload")    ;

          }, child: Text("Scadule after 5s"))
        ],
      ),
    );
  }
}
