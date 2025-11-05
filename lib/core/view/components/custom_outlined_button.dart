import 'package:carzone/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // تأكد من استيراد ScreenUtil

class CustomOutlinedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
 late Color? borderColor;
  final Color? textColor;
  final double? fontSize;
  final EdgeInsetsGeometry? padding;
  final Widget? leadingIcon; // لإضافة أيقونة قبل النص (مثل شعار جوجل)

   CustomOutlinedButton({
    super.key,
        required this.text,
    required this.onPressed,
    this.borderColor,
    this.textColor,
    this.fontSize, // لم يعد له قيمة افتراضية هنا، سيعتمد على ثيم الـ button
    this.padding, // لم يعد له قيمة افتراضية هنا، سيعتمد على ثيم الـ button
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          padding: padding ?? EdgeInsets.symmetric(vertical: 16.h), // استخدام h لـ ScreenUtil
          foregroundColor: textColor ?? AppColors.primary, // لون النص الافتراضي
          side: BorderSide(
            color: AppColors.mainColor, // لون الحدود الافتراضي
            width: 3.w, // استخدام w لـ ScreenUtil
          ),
          textStyle: TextStyle(
            fontSize: fontSize ?? 16.sp, // استخدام sp لـ ScreenUtil، قيمة افتراضية
            fontWeight: FontWeight.bold,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r), // استخدام r لـ ScreenUtil
          ),
        ),
        onPressed: onPressed,
        child: leadingIcon != null
            ? Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            leadingIcon!,
            SizedBox(width: 10.w), // استخدام w لـ ScreenUtil
            Text(text),
          ],
        )
            : Text(text),
      ),
    );
  }
}