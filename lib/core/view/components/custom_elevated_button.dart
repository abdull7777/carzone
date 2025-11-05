import 'package:carzone/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // تأكد من استيراد ScreenUtil

class CustomElevatedButton extends StatelessWidget {
  final String? text;
  final VoidCallback? onPressed; // VoidCallback هو typedef لـ 'void Function()'
  final Color? backgroundColor;
  final Color? textColor;
  final double? fontSize;
  final EdgeInsetsGeometry? padding;
  final Widget? child;

  const CustomElevatedButton({
    super.key,
     this.text,
    required this.onPressed,
    this.backgroundColor,
    this.textColor = Colors.white, // اللون الافتراضي للنص أبيض
    this.fontSize, // لم يعد له قيمة افتراضية هنا، سيعتمد على ثيم الـ button
    this.padding, // لم يعد له قيمة افتراضية هنا، سيعتمد على ثيم الـ button
    this.child,
  }): assert(text != null || child != null, 'Either text or child must be provided.');

  @override
  Widget build(BuildContext context) {
    final Widget buttonContent = child ??
        Text(
          text!, // نستخدم text! بأمان بسبب الـ assert
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        );
    return SizedBox(
      width: double.infinity, // لجعل الزر يمتد على عرض الشاشة
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: padding ?? EdgeInsets.symmetric(vertical: 16.h), // استخدام h لـ ScreenUtil
          backgroundColor: backgroundColor ?? AppColors.mainColor, // يستخدم لون الثيم الافتراضي إذا لم يتم تحديد لون
          foregroundColor: textColor,
          textStyle: TextStyle(
            fontSize: fontSize ?? 16.sp, // استخدام sp لـ ScreenUtil، قيمة افتراضية
            fontWeight: FontWeight.bold,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r), // استخدام r لـ ScreenUtil
          ),
        ),
        onPressed: onPressed,
        child: buttonContent,
      ),
    );
  }
}