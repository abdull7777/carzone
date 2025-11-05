import 'package:flutter/material.dart';

enum NotificationType {
  ad,       // إعلان عن سيارة
  accepted, // تم قبول إعلان
  rejected, // تم رفض إعلان
  general,  // إشعار عام (إذا أردت لاحقًا)
}

class NotificationItem {
  final String title;
  final String? subtitle; // للرسالة أو تفاصيل الإعلان
  final NotificationType type;
  final bool isRead; // لتتبع ما إذا تم قراءة الإشعار

  NotificationItem({
    required this.title,
    this.subtitle,
    required this.type,
    this.isRead = false,
  });

// يمكنك إضافة دالة toMap/fromMap إذا كنت تتعامل مع بيانات من API
}