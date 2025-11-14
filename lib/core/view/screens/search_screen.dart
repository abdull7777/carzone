import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/model/product.dart';
import '../../../../core/viewmodel/productsvm/products_cubit.dart';
import '../../../../core/viewmodel/productsvm/products_state.dart';
import '../components/cars_grid_view.dart';
import '../components/filter_bottom_sheet.dart';
import '../components/search_filter_bar.dart';


class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // استخدام TextEditingController للتحكم في حقل البحث
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final cubit = context.read<ProductsCubit>();

    // تهيئة حقل البحث بنص البحث الحالي المخزن في حالة الكيوبت
    if (cubit.state is ProductsLoaded) {
      _searchController.text = (cubit.state as ProductsLoaded).currentSearchQuery;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // دالة لتطبيق البحث مباشرة (تُستخدم عند النقر على Enter أو تغير النص)
  void _applySearch(String query) {
    // استدعاء دالة الفلترة المحلية في الكيوبت
    context.read<ProductsCubit>().applySearchAndFilters(searchQuery: query);
  }

  // دالة لعرض ورقة الفلترة السفلية
  void _showFilterBottomSheet(BuildContext context) {
    final cubit = context.read<ProductsCubit>();
    final currentFilters = (cubit.state is ProductsLoaded)
        ? (cubit.state as ProductsLoaded).currentFilters
        : <String, dynamic>{};

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        // نستخدم المكون الذي أنشأته FilterBottomSheet
        return FilterBottomSheet(
          // عند تطبيق الفلاتر من ورقة العمل، نستدعي دالة applySearchAndFilters
          onApplyFilters: (filters) {
            // نمرر الفلاتر الجديدة، وندع دالة applySearchAndFilters تستخدم نص البحث الحالي
            cubit.applySearchAndFilters(filters: filters);
          },
          initialFilters: currentFilters,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Text(
          'البحث والفلترة',
          style: TextStyle(
            color: AppColors.textColor,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, size: 24.sp, color: AppColors.textColor),
          onPressed: () {
            // عند الخروج من شاشة البحث، نقوم بمسح معايير البحث والفلترة
            context.read<ProductsCubit>().applySearchAndFilters(
              searchQuery: '',
              filters: {},
            );
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Column(
        children: [
          // شريط البحث والفلترة
          SearchFilterBar(
            searchController: _searchController,
            onSearchSubmitted: _applySearch, // تطبيق البحث عند الضغط على Enter
            onSearchChanged: _applySearch,   // تطبيق البحث أثناء الكتابة (بحث فوري)
            onFilterPressed: () => _showFilterBottomSheet(context),
          ),

          // عرض النتائج باستخدام BlocBuilder
          Expanded(
            child: BlocBuilder<ProductsCubit, ProductsState>(
              builder: (context, state) {
                if (state is ProductsLoading) {
                  // يجب أن لا يحدث هذا إلا إذا لم يتم تحميل البيانات الأولية بعد
                  return Center(
                    child: CircularProgressIndicator(color: AppColors.mainColor),
                  );
                } else if (state is ProductsLoaded) {
                  // نستخدم displayedProducts التي تم تصفيتها محلياً
                  final List<ProductModel> displayedCars = state.displayedProducts;

                  return CarsGridView(
                    cars: displayedCars,
                    emptyMessage: 'لا توجد سيارات مطابقة لمعايير البحث أو الفلترة. (${displayedCars.length} نتائج)',
                  );
                } else if (state is ProductsError) {
                  return Center(
                    child: Text(
                      'حدث خطأ: ${state.message}',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.red, fontSize: 18.sp),
                    ),
                  );
                }

                // حالة أولية أو غير محملة
                return Center(
                  child: Text(
                    'قم بالبحث أو تطبيق الفلاتر لعرض النتائج.',
                    style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}