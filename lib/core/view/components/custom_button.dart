import 'package:carzone/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
   String? text;
  final VoidCallback onPressed;
   Color? color;
   IconData? icon;
  final Color backgrouncolor;
  final double width;
  final double heigth;
   CustomButton({super.key, this.text,this.icon, required this.onPressed,  this.color, required this.backgrouncolor, required this.width, required this.heigth});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgrouncolor,
        minimumSize:  Size(
            // 398.w, 56.h
            width ,heigth
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r),side: BorderSide(color: AppColors.mainColor,width: 3.w)),
      ),
      onPressed: onPressed,

      label:  Text(
        text!,
        style:  TextStyle(fontSize: 16.sp, color:color,fontWeight: FontWeight.bold),
      ), 
      icon:Icon(icon,size: 36.sp,) ,

    );
  }
}
