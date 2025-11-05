import 'package:carzone/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../theme/app_assets.dart';
class GoogleLogin extends StatelessWidget{
  final VoidCallback? onPressed;

  const GoogleLogin({super.key,
    required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap:onPressed,
      child: CircleAvatar(
        radius: 30.r,
        backgroundColor: AppColors.iconColor,
        child: SvgPicture.asset(
          width: 44.w,
          height: 44.w,
          AppAssets.googleLogin,
        ),

      ),
    );
  }

}