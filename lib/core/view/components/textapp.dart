import 'package:carzone/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class TextApp extends StatelessWidget{
  String? title;
  String? subtitle;
  String? subtitle2;
  TextApp({this.title,this.subtitle,this.subtitle2});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 177.h,
      width: 430.w,
      decoration: BoxDecoration(
        color:  AppColors.mainColor,
        borderRadius: BorderRadius.only(bottomLeft:Radius.circular(8.r),bottomRight:Radius.circular(8.r)),
      ),
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title!,style: TextStyle(color: AppColors.primary,fontSize: 24.sp,fontWeight: FontWeight.bold),),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pushReplacementNamed(context, '/register');
                  },
                    child: Text(subtitle2!,style: TextStyle(color: AppColors.primary,fontSize: 16.sp,fontWeight: FontWeight.bold),)),
                Text(subtitle!,style: TextStyle(color: AppColors.primary,fontSize: 16.sp,),),

              ],
            ),

          ],),
      ),
    );
  }

}