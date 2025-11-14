import 'package:carzone/core/theme/app_assets.dart';
import 'package:carzone/core/theme/app_colors.dart';
import 'package:carzone/core/view/screens/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../../core/model/product.dart';
import '../../../../core/viewmodel/productsvm/products_cubit.dart'; // استيراد Cubit
import '../../../../core/viewmodel/productsvm/products_state.dart'; // استيراد حالات Cubit
import '../components/horizontal_car_list.dart'; // افترض وجودها
import '../components/search_filter_bar.dart'; // استيراد SearchFilterBar
import '../components/section_header.dart'; // افترض وجودها
import 'details_screen.dart'; // افترض وجودها
 // **إضافة استيراد شاشة البحث للانتقال إليها**


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();
    // جلب المنتجات عند بدء تشغيل الشاشة
    // يتم استدعاء loadInitialProducts لجلب القائمة الكاملة وتخزينها
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // **الآن الكيوبت يطلب ProductsRepo في الباني**
      context.read<ProductsCubit>().loadInitialProducts();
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

  // دالة لمعالجة النقر على شريط البحث
  void _onSearchTapped() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const SearchScreen(),
      ),
    );
  }


  // دالة مساعدة لعرض المحتوى الذي يعتمد على البيانات المحملة
  Widget _buildContent(List<ProductModel> productModel) {
    // نستخدم القائمة الكاملة productModel هنا لتقسيمها إلى أقسام ثابتة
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
          // نستخدم قائمة المنتجات الكاملة المحملة
          cars: productModel.where((p) => p.carStatus.toLowerCase() == 'جديد').toList(), // مقارنة الحالة بشكل آمن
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
          // نستخدم قائمة المنتجات الكاملة المحملة
          cars: productModel.where((p) => p.carStatus.toLowerCase() != 'جديد').toList(), // مقارنة الحالة بشكل آمن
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
                            'المنصورة', // هذه القيمة ثابتة حالياً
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

            // شريط البحث والفلترة (يؤدي النقر عليه إلى شاشة البحث)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              child: GestureDetector(
                onTap: _onSearchTapped, // عند النقر على الشريط بالكامل
                child: AbsorbPointer( // منع التفاعل مع حقل النص داخله
                  child: SearchFilterBar(
                    onSearchSubmitted: (ctx){},
                    onSearchChanged: (query) {},
                    // دالة الفلترة يجب أن تؤدي أيضاً إلى شاشة البحث
                    onFilterPressed: _onSearchTapped,
                  ),
                ),
              ),
            ),

            // 2. المحتوى التمريري - يعتمد على حالة الـ Cubit
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              child: BlocBuilder<ProductsCubit, ProductsState>(
                builder: (context, state) {
                  // نستخدم allProducts لتقسيم القوائم الثابتة في الشاشة الرئيسية
                  final List<ProductModel> products = (state is ProductsLoaded)
                      ? state.allProducts
                      : [];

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
                    if (products.isEmpty) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 100.h, horizontal: 20.w),
                        child: Center(
                          child: Text(
                            'لا توجد منتجات حاليًا لعرضها.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: AppColors.textColor, fontSize: 18.sp),
                          ),
                        ),
                      );
                    }
                    return _buildContent(products);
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