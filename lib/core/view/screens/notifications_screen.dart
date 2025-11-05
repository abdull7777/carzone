import 'package:carzone/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../model/notification_item.dart';
import '../components/notification_card.dart';


class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // قائمة الإشعارات الوهمية
  final List<NotificationItem> _notifications = [
    NotificationItem(
      title: 'عنوان الاشعار',
      subtitle: 'الرسالة',
      type: NotificationType.ad,
      isRead: false,
    ),
    NotificationItem(
      title: 'عنوان الاشعار',
      subtitle: 'الرسالة',
      type: NotificationType.ad,
      isRead: true, // إشعار مقروء
    ),
    NotificationItem(
      title: 'تم قبول اعلانك',
      type: NotificationType.accepted,
      isRead: false,
    ),
    NotificationItem(
      title: 'تم رفض اعلانك',
      type: NotificationType.rejected,
      isRead: false,
    ),
    NotificationItem(
      title: 'تحديث جديد في التطبيق',
      subtitle: 'تفاصيل حول التحديثات والميزات الجديدة المضافة.',
      type: NotificationType.general,
      isRead: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor:AppColors.primary ,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 24.sp),
          onPressed: () {
            // Navigator.of(context).pop();
          },
        ),
        title: Text(
          'الاشعارات',
          style: TextStyle(
            fontSize: 36.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: _notifications.isEmpty
          ? Center(
        child: Text(
          'لا توجد إشعارات حاليًا.',
          style: TextStyle(fontSize: 16.sp, color: AppColors.textColor),
        ),
      )
          : ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        itemCount: _notifications.length,
        itemBuilder: (context, index) {
          final notification = _notifications[index];
          return NotificationCard(
            notification: notification,
            onTap: () {
              print('Notification tapped: ${notification.title}');
              // يمكنك هنا تغيير حالة الإشعار إلى مقروء
              setState(() {
                _notifications[index] = NotificationItem(
                  title: notification.title,
                  subtitle: notification.subtitle,
                  type: notification.type,
                  isRead: true, // تحديث لـ true عند النقر
                );
              });
              // أو الانتقال إلى شاشة تفاصيل الإشعار
            },
          );
        },
      ),
    );
  }
}