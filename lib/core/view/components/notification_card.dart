import 'package:carzone/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../model/notification_item.dart'; // استيراد نموذج الإشعار

class NotificationCard extends StatelessWidget {
  final NotificationItem notification;
  final VoidCallback? onTap; // يمكن إضافة onTap للتعامل مع النقر على الإشعار

  const NotificationCard({
    super.key,
    required this.notification,
    this.onTap,
  });

  // دالة مساعدة لتحديد الأيقونة واللون بناءً على نوع الإشعار
  Map<String, dynamic> _getIconAndColor(BuildContext context) {
    switch (notification.type) {
      case NotificationType.ad:
        return {'icon': Icons.directions_car_filled, 'color': AppColors.mainColor};
      case NotificationType.accepted:
        return {'icon': Icons.check_circle, 'color': Colors.green};
      case NotificationType.rejected:
        return {'icon': Icons.cancel, 'color': Colors.red};
      default: // NotificationType.general
        return {'icon': Icons.info_outline, 'color': Colors.grey};
    }
  }

  @override
  Widget build(BuildContext context) {
    final iconData = _getIconAndColor(context)['icon'] as IconData;
    final iconColor = _getIconAndColor(context)['color'] as Color;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: AppColors.mainColor, width: 1.w),
          boxShadow: [
            // ظل خفيف جداً لجعلها تبرز قليلاً
            BoxShadow(
              color: AppColors.mainColor,
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // الأيقونة على اليمين (في تصميم RTL)
            Icon(
              iconData,
              color: iconColor,
              size: 37.sp,
            ),
            SizedBox(width: 8.w),
            // العنوان والرسالة
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.title,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (notification.subtitle != null) // عرض الرسالة إذا كانت موجودة
                    Column(
                      children: [
                        SizedBox(height: 4.h),
                        Text(
                          notification.subtitle!,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.textColor,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                ],
              ),
            ),
            // دائرة الإشعار غير المقروء (إذا أردت)
            if (!notification.isRead)
              Padding(
                padding: EdgeInsets.only(right: 8.w), // مسافة عن النص
                child: Container(
                  width: 10.w,
                  height: 10.w,
                  decoration: BoxDecoration(
                    color: AppColors.mainColor, // لون نقطة الإشعار
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}