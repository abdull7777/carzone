import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../model/car.dart';
import '../../model/product.dart';
import 'car_card.dart'; // للانتقال لصفحة التفاصيل

class CarsGridView extends StatelessWidget {
  final List<ProductModel> cars;
  final String emptyMessage; // رسالة في حال عدم وجود سيارات

  const CarsGridView({
    super.key,
    required this.cars,
    this.emptyMessage = 'لا توجد سيارات مطابقة للمعايير.',
  });

  @override
  Widget build(BuildContext context) {
    if (cars.isEmpty) {
      return Center(
        child: Text(
          emptyMessage,
          style: TextStyle(fontSize: 16.sp, color: Colors.grey[600]),
          textAlign: TextAlign.center,
        ),
      );
    }

    return GridView.builder(
      padding: EdgeInsets.all(16.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 0.7, // نسبة العرض إلى الارتفاع لبطاقة السيارة
      ),
      itemCount: cars.length,
      itemBuilder: (context, index) {
        final car = cars[index];
        return GestureDetector(
          onTap: () {
            // عند النقر على بطاقة السيارة، انتقل لصفحة التفاصيل
            // Navigator.of(context).push(
            //   MaterialPageRoute(
            //     builder: (context) => DetailsScreen(carId: car.title), // مرر معرف السيارة الحقيقي
            //   ),
            // );
          },
          child: CarCard(
            imageUrl: car.mainImageUrl,
            title: car.title,
            price: car.price,
            location: car.province,
            status: car.carStatus,
            fuelType: car.fuelType,
          ),
        );
      },
    );
  }
}