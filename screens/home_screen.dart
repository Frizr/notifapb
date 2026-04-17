import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/notification_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Instance dari NotificationService
  final NotificationService _notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    // Meminta izin notifikasi (terutama untuk Android 13+)
    // saat layar Home pertama kali dimuat.
    _notificationService.requestPermission();
  }

  // Fungsi yang dipanggil saat Floating Action Button ditekan
  void _triggerNotification() {
    // Mengambil waktu lokal saat tombol ditekan
    final DateTime now = DateTime.now();
    // Format waktu ke format 24 jam HH:mm:ss menggunakan package intl
    final String formattedTime = DateFormat('HH:mm:ss').format(now);

    // Menampilkan Notifikasi melalui Notification Service
    _notificationService.showNotification(
      id: 0, // ID 0 sudah cukup untuk notifikasi ini, karena hanya satu notifikasi yang terus diupdate
      title: 'Notifikasi Waktu',
      body: 'Anda menekan tombol pada waktu $formattedTime',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Local Notification Demo'),
        centerTitle: true,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ikon ilustrasi
              Icon(
                Icons.notifications_active_outlined,
                size: 80,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 24),

              // Teks yang menjelaskan fungsi aplikasi
              Text(
                'Selamat datang di Demo Notifikasi Lokal!',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Tekan tombol alarm di sudut kanan bawah untuk menguji kemunculan notifikasi instan. '
                'Pastikan Anda telah memberikan izin notifikasi pada perangkat Anda.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.grey[700],
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
      // Floating Action Button untuk memicu notifikasi
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _triggerNotification,
        icon: const Icon(Icons.notifications_active),
        label: const Text('Buat Notifikasi'),
        tooltip: 'Munculkan Notifikasi',
      ),
    );
  }
}
