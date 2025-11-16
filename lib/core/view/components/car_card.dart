import 'package:carzone/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../model/provinces.dart';
import '../../theme/app_assets.dart';

class CarCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String price;
  final ProvinceModel? location;
  final String status; // 'جديد', 'مستعملة', 'مخفضة'
  final String fuelType; // 'جديد', 'مستعملة', 'مخفضة'
  final Color? statusColor; // لون خاص للحالة

   CarCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.price,
     this.location,
    required this.status,
    required this.fuelType,
    this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(

      margin: EdgeInsets.zero, // لإزالة الـ margin الافتراضي من الكارد
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      // clipBehavior: Clip.antiAlias, // لقص الصورة داخل الحدود المستديرة
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.network(
                  imageUrl,
                height: 158.h, // ارتفاع ثابت للصورة
                width: 212.w,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 158.h,
                  width: 210.w,
                  color: Colors.grey[200],
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                ),

              ),
              // Image.network(
              //   imageUrl,
              //
              //
              //   errorBuilder: (context, error, stackTrace) => Container(
              //     height: 158.h,
              //     width: 210.w,
              //     color: Colors.grey[200],
              //     child: const Icon(Icons.broken_image, color: Colors.grey),
              //   ),
              // ),
              Positioned(
                top: 23.h,
                child: Container(
                  height: 20.h,
                  width: 39.w,
                  // padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor ?? Colors.green[600], // لون افتراضي أخضر
                    borderRadius: BorderRadius.circular(3.r),
                  ),
                  child: Center(

                    child: Text(
                      status,
                      style:  TextStyle(
                        color:AppColors.primary,
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                      ),

                    ),
                  ),
                ),
              ),
            ],
          ),
          // SizedBox(height: 8.5.h),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal:37.5.w,vertical: 7.5.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style:  TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                 // SizedBox(height: 4.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                      Container(
                        height: 15.h,
                        width: 34.5.w,
                        decoration: BoxDecoration(
                          color: AppColors.backgrondcolor,
                          borderRadius: BorderRadius.circular(6.r),
                          border: Border.all(width: 1,color: AppColors.textColor)
                        ),
                        child: Center(
                          child: Text(fuelType,
                            style: TextStyle(fontSize: 10.sp,),
                          ),
                        ),
                      ),
                     SizedBox(width: 12.w),
                    Text(
                      location?.name ?? 'غير محددة',
                      style: TextStyle(fontSize: 12.sp,),
                    ),
                  ],
                ),
                 // SizedBox(height: 2.h),
                Text(
                  price,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15.sp,
                    color: AppColors.mainColor, // سعر بلون أزرق مميز
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}