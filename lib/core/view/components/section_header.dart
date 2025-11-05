import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../theme/app_colors.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onSeeAllTapped;

  const SectionHeader({
    super.key,
    required this.title,
    required this.onSeeAllTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 10.0.h), // Padding موحد
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style:  TextStyle(
              fontSize: 32.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          GestureDetector(
            onTap: onSeeAllTapped,
            child: Text(
              'عرض الكل',
              style: TextStyle(
                fontSize: 20.sp,
                color: AppColors.textColor,

              ),
            ),
          ),
        ],
      ),
    );
  }
}