import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../theme/app_colors.dart';

class SearchFilterBar extends StatelessWidget {
  final TextEditingController? searchController;
  final Function(String)? onSearchSubmitted; // عند الضغط على Enter في البحث
  final VoidCallback? onFilterPressed; // عند الضغط على زر الفلترة
  final Function(String)? onSearchChanged; // (اختياري) عند تغير نص البحث

  const SearchFilterBar({
    super.key,
     this.searchController,
    required this.onSearchSubmitted,
     this.onFilterPressed,
    this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 56.h,
              decoration: BoxDecoration(
                color: AppColors.backgrondcolor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: TextField(
                controller: searchController,
                onSubmitted: onSearchSubmitted,
                onChanged: onSearchChanged,
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration(
                  hintText: 'بحث',
                  prefixIcon: Icon(Icons.search, color: AppColors.textColor, size: 27.sp),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0),
                ),
              ),
            ),
          ),
          SizedBox(width: 8.w),
          Container(
            height: 56.h,
            width: 56.w,
            decoration: BoxDecoration(
              color: AppColors.backgrondcolor,// زر الفلترة باللون الأزرق
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: IconButton(
              icon: Icon(Icons.filter_list, color: AppColors.textColor, size: 28.sp),
              onPressed: onFilterPressed,
            ),
          ),
        ],
      ),
    );
  }
}