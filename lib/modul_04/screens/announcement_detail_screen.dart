import 'package:flutter/material.dart';

import '../models/announcement.dart';

class AnnouncementDetailScreen extends StatelessWidget {
  const AnnouncementDetailScreen({super.key, required this.announcement});

  final Announcement announcement;

  @override
  Widget build(BuildContext context) {
    final ColorScheme warna = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Pengumuman'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Tag kategori.
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: warna.primary.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                announcement.category,
                style: TextStyle(
                  color: warna.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Judul.
            Text(
              announcement.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            // Author, tanggal, dan jumlah dibaca.
            Row(
              children: <Widget>[
                Icon(Icons.person_outline, size: 16, color: warna.onSurfaceVariant),
                const SizedBox(width: 4),
                Text(
                  announcement.author,
                  style: TextStyle(fontSize: 13, color: warna.onSurfaceVariant),
                ),
                const SizedBox(width: 16),
                Icon(Icons.calendar_today_outlined,
                    size: 14, color: warna.onSurfaceVariant),
                const SizedBox(width: 4),
                Text(
                  announcement.date,
                  style: TextStyle(fontSize: 13, color: warna.onSurfaceVariant),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: <Widget>[
                Icon(Icons.remove_red_eye_outlined,
                    size: 14, color: warna.onSurfaceVariant),
                const SizedBox(width: 4),
                Text(
                  '${announcement.readCount} kali dibaca',
                  style: TextStyle(fontSize: 13, color: warna.onSurfaceVariant),
                ),
              ],
            ),

            const Divider(height: 32),

            // Isi lengkap pengumuman.
            Text(
              announcement.content,
              style: const TextStyle(fontSize: 15, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}