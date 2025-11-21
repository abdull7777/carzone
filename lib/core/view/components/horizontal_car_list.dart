import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../model/car_lookups_model.dart';

import '../../model/product.dart';
import 'car_card.dart';
 // نحتاج لنموذج Car

class HorizontalCarList extends StatelessWidget {
  final List<ProductModel> cars; // قائمة السيارات لعرضها
  final double cardWidthFraction; // جزء من عرض الشاشة لكل بطاقة (مثلاً 0.45)
  final double listHeight;// ارتفاع ثابت لقائمة السيارات
  final void Function(ProductModel)? onCarTap;
  const HorizontalCarList({
    super.key,
    required this.cars,
    this.cardWidthFraction = 0.45,
    this.listHeight = 230,
    this.onCarTap, // الارتفاع الافتراضي من التصميم
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 253.h,
      width: double.infinity,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding:  EdgeInsets.symmetric(horizontal: 16.0.w),
        itemCount: cars.length,
        separatorBuilder: (context, index) =>  SizedBox(width: 16.w),
        itemBuilder: (context, index) {
          final car = cars[index];
          return GestureDetector(
            onTap: () {
              if (onCarTap != null) {
                onCarTap!(cars[index]);
              }
            },
            child: CarCard(
              imageUrl: car.mainImageUrl!,
              title: car.title,
              price: car.price,
              location: car.province,
              status: car.carStatus,
              fuelType: car.fuelType,
            ),
          );
        },
      ),
    );
  }
}