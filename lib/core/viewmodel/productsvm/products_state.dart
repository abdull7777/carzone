// import '../../model/product.dart';
//
// abstract class ProductsState {
//   // يمكن إضافة الخصائص المشتركة هنا إذا لزم الأمر
// }
// class ProductsLoading extends ProductsState{}
//
// class ProductsLoaded extends ProductsState{
//   // القائمة الأصلية الكاملة (لإعادة تطبيق الفلاتر والبحث محلياً)
//   final List<ProductModel> allProducts;
//   // القائمة التي يتم عرضها في واجهة المستخدم بعد تطبيق الفلاتر
//   final List<ProductModel> displayedProducts;
//
//   // معايير البحث والفلترة الحالية (مهمة لإعادة البناء عند تحديث أحد المعايير)
//   final String currentSearchQuery;
//   final Map<String, dynamic> currentFilters;
//
//   ProductsLoaded({
//     required this.allProducts,
//     required this.displayedProducts,
//     required this.currentSearchQuery,
//     required this.currentFilters,
//   });
//
//   // دالة مساعدة لإنشاء حالة جديدة مع قائمة عرض ومعايير محدثة
//   ProductsLoaded copyWith({
//     List<ProductModel>? displayedProducts,
//     String? currentSearchQuery,
//     Map<String, dynamic>? currentFilters,
//   }) {
//     return ProductsLoaded(
//       allProducts: allProducts,
//       displayedProducts: displayedProducts ?? this.displayedProducts,
//       currentSearchQuery: currentSearchQuery ?? this.currentSearchQuery,
//       currentFilters: currentFilters ?? this.currentFilters,
//     );
//   }
// }
//
// class ProductsError extends ProductsState{
//   final String message;
//   ProductsError(this.message);
// }
// lib/core/viewmodel/productsvm/products_state.dart

import '../../model/product.dart';
import '../../model/provinces.dart'; // 🚀 يجب استيراد موديل المحافظات

abstract class ProductsState {
  // يمكن إضافة الخصائص المشتركة هنا إذا لزم الأمر
}

// ------------------------------------------------------------------
// حالة التحميل
// ------------------------------------------------------------------
class ProductsLoading extends ProductsState{}

// ------------------------------------------------------------------
// حالة تحميل المنتجات بنجاح
// ------------------------------------------------------------------
class ProductsLoaded extends ProductsState{
  // القائمة الأصلية الكاملة (لإعادة تطبيق الفلاتر والبحث محلياً)
  final List<ProductModel> allProducts;

  // 🚀 قائمة المحافظات الكاملة (Lookups Data)
  final List<ProvinceModel> allProvinces;

  // القائمة التي يتم عرضها في واجهة المستخدم بعد تطبيق الفلاتر
  final List<ProductModel> displayedProducts;

  // معايير البحث والفلترة الحالية (مهمة لإعادة البناء عند تحديث أحد المعايير)
  final String currentSearchQuery;
  final Map<String, dynamic> currentFilters;

  ProductsLoaded({
    required this.allProducts,
    required this.allProvinces, // 🚀 تمت إضافتها إلى الباني
    required this.displayedProducts,
    required this.currentSearchQuery,
    required this.currentFilters,
  });

  // دالة مساعدة لإنشاء حالة جديدة مع قائمة عرض ومعايير محدثة
  ProductsLoaded copyWith({
    // لا نحتاج لـ allProducts و allProvinces هنا لأنها ثابتة بعد التحميل الأولي
    List<ProductModel>? displayedProducts,
    String? currentSearchQuery,
    Map<String, dynamic>? currentFilters,
  }) {
    return ProductsLoaded(
      allProducts: allProducts,
      allProvinces: allProvinces, // 🚀 الاحتفاظ بالبيانات الثابتة
      displayedProducts: displayedProducts ?? this.displayedProducts,
      currentSearchQuery: currentSearchQuery ?? this.currentSearchQuery,
      currentFilters: currentFilters ?? this.currentFilters,
    );
  }
}

// ------------------------------------------------------------------
// حالة الخطأ
// ------------------------------------------------------------------
class ProductsError extends ProductsState{
  final String message;
  ProductsError(this.message);
}