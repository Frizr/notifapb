import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;

import 'dart:io';

class NotificationService {
  // Singleton pattern agar instance yang sama dipakai di seluruh aplikasi
  static final NotificationService _notificationService =
      NotificationService._internal();

  factory NotificationService() {
    return _notificationService;
  }

  NotificationService._internal();

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    // Inisialisasi timezone, penting jika nantinya ingin melakukan scheduling
    tz.initializeTimeZones();

    // Icon notifikasi default dari Android (biasanya @mipmap/ic_launcher)
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // Pengaturan init untuk iOS/macOS (meskipun prioritasnya Android, tetap ini adalah best practice)
    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
          requestSoundPermission: false,
          requestBadgePermission: false,
          requestAlertPermission: false,
        );

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsIOS,
        );

    await flutterLocalNotificationsPlugin.initialize(
      // Ensure named parameters are used
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        // Bisa diisi logika saat notifikasi di-tap
        debugPrint('Notifikasi ditekan dengan payload: ${response.payload}');
      },
    );
  }

  /// Meminta izin (Permission) untuk menampilkan notifikasi pada Android 13+
  Future<void> requestPermission() async {
    if (Platform.isAndroid) {
      final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
          flutterLocalNotificationsPlugin
              .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin
              >();

      if (androidImplementation != null) {
        final bool? granted = await androidImplementation
            .requestNotificationsPermission();
        debugPrint('Izin Notifikasi Diberikan: $granted');
      }
    }
  }

  /// Menampilkan notifikasi instan
  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    // Definisi Notification Channel, pastikan importance-nya diset high
    const AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
          'time_notification_channel', // Channel ID
          'Time Notifications', // Channel Name
          channelDescription: 'Channel untuk notifikasi waktu',
          importance: Importance.max,
          priority: Priority.high,
          ticker: 'ticker',
          icon: '@mipmap/ic_launcher',
        );

    const NotificationDetails notificationDetails =
        NotificationDetails(android: androidNotificationDetails);

    // Menampilkan Notifikasi
    await flutterLocalNotificationsPlugin.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: notificationDetails,
      payload: payload,
    );

    // Log ke console sesuai permintaan
    debugPrint('Notifikasi berhasil dibuat: [$title] - [$body]');
  }
}
