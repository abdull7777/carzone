import 'package:carzone/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../model/product.dart'; // استيراد موديل المنتج
import '../../model/provinces.dart'; // استيراد موديل المحافظة
import '../../theme/app_assets.dart';
import '../components/custom_elevated_button.dart';
import '../components/custom_outlined_button.dart';


class DetailsScreen extends StatefulWidget {
  // تم تغيير carId إلى product
  final ProductModel? product;

  const DetailsScreen({super.key, this.product});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  // سنستخدم صور المنتج الحقيقية لاحقاً، لكن نحافظ على القائمة الوهمية الآن للعرض
  final List<String> _carImages = [
    AppAssets.car,
    AppAssets.car,
    AppAssets.car,
    AppAssets.car,
    AppAssets.car,
    AppAssets.car,
    AppAssets.car,
    AppAssets.googleLogin,

  ];

  int _currentImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    // التحقق من وجود بيانات المنتج
    final product = widget.product;
    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: Text('خطأ')),
        body: Center(child: Text('لا توجد بيانات لعرض تفاصيل السيارة.')),
      );
    }

    // افتراضياً: نستخدم Main Image URL إذا كان موجوداً، أو نعود للصور الوهمية
    final displayImages = [
      if (product.mainImageUrl!.isNotEmpty) product.mainImageUrl,
      // قد تحتاج لجلب صور إضافية إذا كان الـ API يدعم ذلك
      ..._carImages, // الصور الوهمية كـ Fallback
    ].toSet().toList(); // إزالة التكرارات

    final mainImage = displayImages.isNotEmpty ? displayImages[_currentImageIndex] : AppAssets.car;

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [

                Image.network( // ملاحظة: قد تحتاج لاستخدام Image.network إذا كانت الصور URLs حقيقية
                  mainImage!,
                  width: double.infinity,
                  height: 289.h,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 289.h,
                    width: double.infinity,
                    color: AppColors.textColor,
                    child:  Icon(Icons.broken_image, color:AppColors.textColor),
                  ),

                ),

                // زر الرجوع
                Positioned(
                  top: 27.h,
                  left: 16.w,
                  child: Container(
                    height: 44.h,
                    width: 44.h,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, size: 24.sp),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                ),

                Padding(
                  padding:  EdgeInsets.only(top:287.0.h),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(24.r),topRight: Radius.circular(24.r) ),),
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 39.h),
                          SizedBox(
                            height: 104.h,
                            // عرض الصور المصغرة
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: displayImages.length,
                              separatorBuilder: (context, index) => SizedBox(width: 16.w),
                              itemBuilder: (context, index) {
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _currentImageIndex = index;
                                    });
                                  },
                                  child: Container(
                                    width: 87.w,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8.r),
                                      // Border للمؤشر
                                      border: Border.all(
                                        color: _currentImageIndex == index ? Theme.of(context).primaryColor : Colors.transparent,
                                        width: 2.w,
                                      ),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: Image.asset( // ملاحظة: قد تحتاج لاستخدام Image.network
                                      displayImages[index]!,

                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) => Container(
                                        height: 158.h,
                                        width: 210.w,
                                        color: AppColors.textColor,
                                        child:  Icon(Icons.broken_image, color:AppColors.textColor ),
                                      ),

                                    ),

                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 34.h),

                          Row(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  // استخدام حالة السيارة الحقيقية
                                  color: product.carStatus == 'جديد' ? Colors.green[600] : AppColors.mainColor,
                                  borderRadius: BorderRadius.circular(3.r),
                                ),
                                height: 20.h,
                                width: 39.w,
                                child: Center(
                                  child: Text(
                                    product.carStatus, // عرض حالة السيارة
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                              ),
                              SizedBox(width: 9.w),
                              Text(
                                // عرض عنوان المنتج الحقيقي
                                product.title,
                                style: TextStyle(
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.bold,

                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2.h),
                          Row(

                            children: [


                              IconButton(
                                onPressed: () {
                                  print('Navigate on map');
                                },
                                icon: Icon(Icons.location_on, color: Theme.of(context).primaryColor, size: 28.sp),
                              ),
                              SizedBox(width: 9.w),
                              Text(
                                // استخدام الكائن المُثرى (province)
                                ' ${product.province?.name ?? 'غير متوفر'}',
                                style: TextStyle(fontSize: 16.sp, color: AppColors.textColor),
                              ),
                            ],
                          ),

                          SizedBox(height: 8.h),

                          // معلومات الناشر (بيانات وهمية حالياً، تحتاج لربط بـ User/Auth Model)
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 20.r,
                                backgroundColor: AppColors.textColor,
                                child: Icon(Icons.person, size: 24.sp),
                              ),
                              SizedBox(width: 4.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'قاسم حسن', // وهمي
                                    style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    product.createdAt.toString().split(' ')[0], // عرض تاريخ الإنشاء
                                    style: TextStyle(fontSize: 6.sp, color:AppColors.textColor),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          // معلومات السيارة الأساسية
                          Text(
                            product.modelCar, // عرض موديل السيارة
                            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 8.h),
                          Text("${product.engineNumber} - ${product.fuelType}"), // عرض رقم المحرك ونوع الوقود
                          SizedBox(height: 8.h),
                          // تفاصيل أكثر
                          Text(
                            'تفاصيل أكثر',
                            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            product.description, // عرض الوصف الحقيقي
                            style: TextStyle(fontSize: 14.sp, color: Colors.black87, height: 1.5),
                            textAlign: TextAlign.justify,
                          ),
                          SizedBox(height: 16.h),
                          // السعر
                          Text(
                            '${product.price} دولار', // عرض السعر الحقيقي
                            style: TextStyle(
                              fontSize: 32.sp,
                              fontWeight: FontWeight.bold,

                            ),
                          ),
                          SizedBox(height: 14.h),
                          // أزرار الاتصال والمراسلة
                          Row(
                            children: [
                              Expanded(
                                child: CustomOutlinedButton(

                                  text: 'اتصل',
                                  leadingIcon:Icon(Icons.call) ,
                                  textColor: AppColors.mainColor,
                                  onPressed: (){},

                                  borderColor: AppColors.mainColor,
                                  padding: EdgeInsets.symmetric(vertical: 14.h),
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: CustomElevatedButton(
                                  backgroundColor: Colors.green,
                                  text: 'واتساب',
                                  onPressed: (){},
                                  padding: EdgeInsets.symmetric(vertical: 14.h),
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: EdgeInsets.fromLTRB(0.w, 10.h, 0.w, 20.h),
                            child: CustomElevatedButton(
                              text: " انشاء حساب",
                              onPressed: (){},
                              padding: EdgeInsets.symmetric(vertical: 16.h,),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],

            ),

          ],
        ),
      ),
    );
  }
}
