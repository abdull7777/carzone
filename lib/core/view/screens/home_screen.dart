import 'package:carzone/core/theme/app_assets.dart';
import 'package:carzone/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // استيراد Bloc


import '../../model/product.dart';
import '../../repositories/products_repo/api_products.dart'; // استيراد ApiProducts
import '../../viewmodel/productsvm/products_cubit.dart'; // استيراد Cubit
import '../../viewmodel/productsvm/products_state.dart'; // استيراد حالات Cubit
import '../components/horizontal_car_list.dart';
import '../components/search_filter_bar.dart';
import '../components/section_header.dart';
import 'details_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  // تم حذف القائمة الوهمية _carsData

  @override
  void initState() {
    super.initState();
    // جلب المنتجات عند بدء تشغيل الشاشة
    // يجب التأكد من توفير ProductsCubit في أعلى الشجرة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // إطلاق عملية جلب البيانات عند إنشاء الـ Widget
      context.read<ProductsCubit>().loadProducts(ApiProducts());
    });
  }

  // دالة لمعالجة النقر على السيارة والانتقال
  void _navigateToDetails(ProductModel product) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => DetailsScreen(product: product), // تمرير كائن المنتج كاملاً
      ),
    );
  }

  // دالة مساعدة لعرض المحتوى الذي يعتمد على البيانات المحملة
  Widget _buildContent(List<ProductModel> productModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // قسم "قريبة منك" (يستخدم قائمة السيارات المحملة)
        SectionHeader(
          title: 'قريبة منك',
          onSeeAllTapped: () {
            print('عرض الكل قريبة منك');
          },
        ),
        // تم إضافة دالة النقر هنا
        HorizontalCarList(
          cars: productModel,
          onCarTap: _navigateToDetails, // تمرير الدالة للـ HorizontalCarList
        ),

        SizedBox(height: 20.h),

        // قسم "جديدة" (يستخدم قائمة السيارات المحملة)
        SectionHeader(
          title: 'جديدة',
          onSeeAllTapped: () {
            print('عرض الكل جديدة');
          },
        ),
        HorizontalCarList(
          cars: productModel.where((p) => p.carStatus == 'جديد').toList(),
          onCarTap: _navigateToDetails, // تمرير الدالة للـ HorizontalCarList
        ),

        SizedBox(height: 20.h),

        // قسم "مستعملة" (يستخدم قائمة السيارات المحملة)
        SectionHeader(
          title: 'مستعملة',
          onSeeAllTapped: () {
            print('عرض الكل مستعملة');
          },
        ),
        HorizontalCarList(
          cars: productModel.where((p) => p.carStatus != 'جديد').toList(),
          onCarTap: _navigateToDetails, // تمرير الدالة للـ HorizontalCarList
        ),

        // مسافة نهائية
        SizedBox(height: 40.h),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SingleChildScrollView(
        padding: EdgeInsets.only(top: 50.h), // فقط مسافة علوية للـ Status Bar
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. قسم شريط البحث والفلترة (العنوان والأيقونات)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // الصف العلوي (الذي يضم الأيقونة وعمود المحافظة)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // أيقونة الإشعارات
                      Stack(
                        children: [
                          Container(
                            child: IconButton(
                              icon: Icon(Icons.notifications_none, size:27.h, weight:24.w),
                              onPressed: () {
                                print('Notifications tapped');
                              },
                            ),
                            width: 52.w,
                            height: 48.h,
                            decoration: BoxDecoration(
                              color: AppColors.iconColor,
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                          ),
                          Positioned(
                            right: 5,
                            top: 4,
                            child: Container(
                              padding: EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: AppColors.mainColor,
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              constraints: BoxConstraints(
                                minWidth: 15.w,
                                minHeight: 15.h,
                              ),
                              child: Text(
                                '1',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize:9.sp,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(width: 10.w), // المسافة المطلوبة بين الأيقونة والعنوان

                      // عمود المحافظة
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'المحافظة',
                            style: TextStyle(fontSize: 24.sp ,fontWeight: FontWeight.bold,),
                          ),
                          Text(
                            'المنصورة', // هذه القيمة ثابتة حالياً، يمكنك ربطها بـ Shared Preferences أو User Location لاحقاً
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // شريط البحث والفلترة (تم وضعه خارج Container العنوان لضبط المساحات)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              child: SearchFilterBar(
                onSearchSubmitted: (ctx){},
                onSearchChanged: (query) {},
              ),
            ),

            // 2. المحتوى التمريري - يعتمد على حالة الـ Cubit
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              child: BlocBuilder<ProductsCubit, ProductsState>(
                builder: (context, state) {
                  if (state is ProductsLoading) {
                    // حالة التحميل
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 100.h),
                      child: Center(
                        child: CircularProgressIndicator(color: AppColors.mainColor),
                      ),
                    );
                  } else if (state is ProductsLoaded) {
                    // حالة تحميل البيانات بنجاح: عرض القوائم
                    return _buildContent(state.items);
                  } else if (state is ProductsError) {
                    print(state.message);
                    // حالة الخطأ: عرض رسالة الخطأ
                    return Padding(
                        padding: EdgeInsets.symmetric(vertical: 100.h, horizontal: 20.w),
                        child: Center(
                          child: Text(
                            state.message,

                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.red, fontSize: 18.sp),
                          ),

                        ));

                  }

                  // حالة أولية
                  return const SizedBox.shrink();
                },

              ),
            ),
          ],
        ),
      ),
    );
  }
}
