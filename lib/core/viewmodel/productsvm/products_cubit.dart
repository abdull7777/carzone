// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../helpers/api_response_manager.dart';
// import '../../repositories/products_repo/products_repo.dart';
//
// import '../../enums/status_enum.dart';
// import '../../model/product.dart';
// import 'products_state.dart';
//
// class ProductsCubit extends Cubit<ProductsState>{
//   // حقل خاص لحقن المستودع (Dependency Injection)
//   final ProductsRepo _repo;
//
//   // الباني: يستقبل المستودع ويضع حالة التحميل الأولية
//   ProductsCubit(this._repo):super(ProductsLoading());
//
//   /// 1. دالة التحميل الأولي: لجلب جميع البيانات من المستودع وتخزينها محلياً.
//   /// يتم استدعاؤها مرة واحدة عند تهيئة الشاشة الرئيسية.
//   void loadInitialProducts() async {
//     // نتحقق إذا كانت البيانات محملة بالفعل لتجنب الجلب المتكرر غير الضروري
//     if (state is ProductsLoaded) return;
//
//     emit(ProductsLoading());
//
//     try {
//       // جلب جميع البيانات من المستودع
//       // لا يتم تمرير معايير البحث والفلترة هنا لضمان جلب القائمة الكاملة
//       ApiResponseManager result = await _repo.loadProducts();
//
//       if(result.status == ResponseStatus.success){
//         if(result.data is List<ProductModel>){
//           final allProducts = result.data as  List<ProductModel>;
//           // تخزين القائمة الكاملة وعرضها مبدئياً كقائمة معروضة
//           emit(ProductsLoaded(
//             allProducts: allProducts,
//             displayedProducts: allProducts,
//             currentSearchQuery: '',
//             currentFilters: {}, // لا يوجد فلاتر مطبقة بعد
//           ));
//         } else {
//           emit(ProductsError("خطأ: تنسيق البيانات المستلمة غير صحيح."));
//         }
//       } else {
//         emit(ProductsError(result.errorMessage ?? "فشل غير متوقع في جلب المنتجات."));
//       }
//     } catch (e) {
//       emit(ProductsError("فشل في الاتصال أو معالجة البيانات: ${e.toString()}"));
//     }
//   }
//
//   /// 2. دالة البحث والتصفية المحلية: لتطبيق المنطق على البيانات المخزنة داخلياً.
//   /// هذه الدالة هي البديل عن دالة loadProducts القديمة.
//   void applySearchAndFilters({
//     String? searchQuery,
//     Map<String, dynamic>? filters,
//   }) {
//     // يجب أن نكون في حالة المنتجات المحملة لتطبيق البحث
//     if (state is! ProductsLoaded) return;
//
//     final currentState = state as ProductsLoaded;
//
//     // تحديد معايير البحث والفلترة الجديدة (استخدام القيم الحالية كـ Fallback)
//     final query = (searchQuery ?? currentState.currentSearchQuery).trim();
//     final activeFilters = filters ?? currentState.currentFilters;
//
//     // نبدأ بقائمة المنتجات الكاملة المخزنة (All Products)
//     List<ProductModel> tempProducts = List.from(currentState.allProducts);
//
//     // ************* منطق البحث النصي *************
//     if (query.isNotEmpty) {
//       final queryLower = query.toLowerCase();
//       tempProducts = tempProducts.where((product) {
//         // البحث في العنوان وموديل السيارة
//         final titleLower = product.title.toLowerCase();
//         final modelLower = product.modelCar.toLowerCase();
//         // البحث عن اسم الماركة واسم المحافظة (لزيادة شمولية البحث)
//         final brandNameLower = product.brand?.name.toLowerCase() ?? '';
//         final provinceNameLower = product.province?.name.toLowerCase() ?? '';
//
//         return titleLower.contains(queryLower)
//             || modelLower.contains(queryLower)
//             || brandNameLower.contains(queryLower)
//             || provinceNameLower.contains(queryLower);
//       }).toList();
//     }
//
//     // ************* منطق التصفية (Filters Logic) *************
//     if (activeFilters.isNotEmpty) {
//
//       // مثال 1: التصفية حسب الماركة ID (brandsIds)
//       // نفترض أن الفلتر يمرر قائمة من معرفات الماركات
//       final List<int>? brandsIds = activeFilters['brandsIds'] as List<int>?;
//       if (brandsIds != null && brandsIds.isNotEmpty) {
//         tempProducts = tempProducts.where((product) {
//           // التحقق من وجود ID الماركة ومطابقته لأي من الـ IDs المختارة
//           return product.brandId != null && brandsIds.contains(product.brandId);
//         }).toList();
//       }
//
//       // مثال 2: التصفية حسب المدينة ID (provincesIds)
//       final List<int>? provincesIds = activeFilters['provincesIds'] as List<int>?;
//       if (provincesIds != null && provincesIds.isNotEmpty) {
//         tempProducts = tempProducts.where((product) {
//           // التحقق من وجود ID المحافظة ومطابقته لأي من الـ IDs المختارة
//           return product.provinceId != null && provincesIds.contains(product.provinceId);
//         }).toList();
//       }
//
//       // مثال 3: التصفية حسب نوع الوقود (fuelType)
//       final String? fuelType = activeFilters['fuelType'] as String?;
//       if (fuelType != null && fuelType.isNotEmpty) {
//         tempProducts = tempProducts.where((product) {
//           // مقارنة نوع الوقود
//           return product.fuelType.toLowerCase() == fuelType.toLowerCase();
//         }).toList();
//       }
//
//       // مثال 4: التصفية حسب حالة السيارة (carStatus) - جديد/مستعمل
//       final String? carStatus = activeFilters['carStatus'] as String?;
//       if (carStatus != null && carStatus.isNotEmpty) {
//         tempProducts = tempProducts.where((product) {
//           // مقارنة حالة السيارة
//           return product.carStatus.toLowerCase() == carStatus.toLowerCase();
//         }).toList();
//       }
//
//       // مثال 5: التصفية حسب نطاق السعر (minPrice / maxPrice)
//       final double? minPrice = activeFilters['minPrice'] is int ? (activeFilters['minPrice'] as int).toDouble() : activeFilters['minPrice'] as double?;
//       final double? maxPrice = activeFilters['maxPrice'] is int ? (activeFilters['maxPrice'] as int).toDouble() : activeFilters['maxPrice'] as double?;
//
//       if (minPrice != null || maxPrice != null) {
//         tempProducts = tempProducts.where((product) {
//           // محاولة تحويل السعر من String إلى Double
//           final carPrice = double.tryParse(product.price);
//           if (carPrice == null) return false;
//
//           bool passesMin = minPrice == null || carPrice >= minPrice;
//           bool passesMax = maxPrice == null || carPrice <= maxPrice;
//
//           return passesMin && passesMax;
//         }).toList();
//       }
//     }
//
//     // إصدار حالة جديدة تحمل القائمة المفلترة والمعايير الحالية
//     emit(currentState.copyWith(
//       displayedProducts: tempProducts,
//       currentSearchQuery: query,
//       currentFilters: activeFilters,
//     ));
//   }
// }
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/api_response_manager.dart';
import '../../repositories/products_repo/products_repo.dart';

import '../../enums/status_enum.dart';
import '../../model/product.dart';
import '../../model/provinces.dart'; // 🚀 استيراد موديل المحافظات
import 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState>{
  // حقل خاص لحقن المستودع (Dependency Injection)
  final ProductsRepo _repo;

  // الباني: يستقبل المستودع ويضع حالة التحميل الأولية
  ProductsCubit(this._repo):super(ProductsLoading());

  // -------------------------------------------------------------
  // 1. دالة التحميل الأولي: لجلب المنتجات والمحافظات معًا
  // -------------------------------------------------------------
  void loadInitialProducts() async {
    // نتحقق إذا كانت البيانات محملة بالفعل لتجنب الجلب المتكرر غير الضروري
    if (state is ProductsLoaded) return;

    emit(ProductsLoading());

    try {
      // 🚀 جلب البيانات بالتوازي باستخدام Future.wait لتحسين الأداء
      final results = await Future.wait([
        _repo.loadProducts(),      // جلب المنتجات
        _repo.fetchProvinces(),    // جلب المحافظات (يجب أن تكون هذه الدالة موجودة)
      ]);

      final productsResult = results[0];
      final provincesResult = results[1];

      // 🚀 التحقق من نجاح كلا العمليتين
      if(productsResult.status == ResponseStatus.success && provincesResult.status == ResponseStatus.success){

        final allProducts = productsResult.data as List<ProductModel>?;
        final allProvinces = provincesResult.data as List<ProvinceModel>?;

        // التحقق من أن البيانات ليست null وأنها من النوع الصحيح (قائمة)
        if(allProducts != null && allProvinces != null){
          // تخزين القائمة الكاملة وعرضها مبدئياً كقائمة معروضة
          emit(ProductsLoaded(
            allProducts: allProducts,
            displayedProducts: allProducts,
            currentSearchQuery: '',
            currentFilters: {},
            allProvinces: allProvinces, // 🚀 تخزين المحافظات
          ));
        } else {
          // خطأ في تنسيق البيانات المستلمة (بيانات المنتجات أو المحافظات غير قائمة)
          emit(ProductsError("خطأ: تنسيق بيانات المنتجات أو المحافظات المستلم غير صحيح."));
        }
      } else {
        // فشل في إحدى العمليتين
        String errorMsg = "فشل في جلب البيانات الأولية: ";
        if(productsResult.status != ResponseStatus.success) errorMsg += productsResult.errorMessage ?? 'فشل المنتجات. ';
        if(provincesResult.status != ResponseStatus.success) errorMsg += provincesResult.errorMessage ?? 'فشل المحافظات. ';

        emit(ProductsError(errorMsg));
      }
    } catch (e) {
      emit(ProductsError("فشل في الاتصال أو معالجة البيانات: ${e.toString()}"));
    }
  }

  // -------------------------------------------------------------
  // 2. دالة البحث والتصفية المحلية: لتطبيق المنطق على البيانات المخزنة داخلياً.
  // -------------------------------------------------------------
  void applySearchAndFilters({
    String? searchQuery,
    Map<String, dynamic>? filters,
  }) {
    // يجب أن نكون في حالة المنتجات المحملة لتطبيق البحث
    if (state is! ProductsLoaded) return;

    final currentState = state as ProductsLoaded;

    // تحديد معايير البحث والفلترة الجديدة (استخدام القيم الحالية كـ Fallback)
    final query = (searchQuery ?? currentState.currentSearchQuery).trim();
    final activeFilters = filters ?? currentState.currentFilters;

    // نبدأ بقائمة المنتجات الكاملة المخزنة (All Products)
    List<ProductModel> tempProducts = List.from(currentState.allProducts);

    // ************* منطق البحث النصي *************
    if (query.isNotEmpty) {
      final queryLower = query.toLowerCase();
      tempProducts = tempProducts.where((product) {
        // البحث في العنوان وموديل السيارة
        final titleLower = product.title.toLowerCase();
        final modelLower = product.modelCar.toLowerCase();
        // البحث عن اسم الماركة واسم المحافظة (لزيادة شمولية البحث)
        final brandNameLower = product.brand?.name.toLowerCase() ?? '';
        final provinceNameLower = product.province?.name.toLowerCase() ?? '';

        return titleLower.contains(queryLower)
            || modelLower.contains(queryLower)
            || brandNameLower.contains(queryLower)
            || provinceNameLower.contains(queryLower);
      }).toList();
    }

    // ************* منطق التصفية (Filters Logic) *************
    if (activeFilters.isNotEmpty) {

      // مثال 1: التصفية حسب الماركة ID (brandsIds)
      final List<int>? brandsIds = activeFilters['brandsIds'] as List<int>?;
      if (brandsIds != null && brandsIds.isNotEmpty) {
        tempProducts = tempProducts.where((product) {
          return product.brandId != null && brandsIds.contains(product.brandId);
        }).toList();
      }

      // مثال 2: التصفية حسب المدينة ID (provincesIds)
      final List<int>? provincesIds = activeFilters['provincesIds'] as List<int>?;
      if (provincesIds != null && provincesIds.isNotEmpty) {
        tempProducts = tempProducts.where((product) {
          return product.provinceId != null && provincesIds.contains(product.provinceId);
        }).toList();
      }

      // مثال 3: التصفية حسب نوع الوقود (fuelType)
      final String? fuelType = activeFilters['fuelType'] as String?;
      if (fuelType != null && fuelType.isNotEmpty) {
        tempProducts = tempProducts.where((product) {
          return product.fuelType.toLowerCase() == fuelType.toLowerCase();
        }).toList();
      }

      // مثال 4: التصفية حسب حالة السيارة (carStatus) - جديد/مستعمل
      final String? carStatus = activeFilters['carStatus'] as String?;
      if (carStatus != null && carStatus.isNotEmpty) {
        tempProducts = tempProducts.where((product) {
          return product.carStatus.toLowerCase() == carStatus.toLowerCase();
        }).toList();
      }

      // مثال 5: التصفية حسب نطاق السعر (minPrice / maxPrice)
      final double? minPrice = activeFilters['minPrice'] is int ? (activeFilters['minPrice'] as int).toDouble() : activeFilters['minPrice'] as double?;
      final double? maxPrice = activeFilters['maxPrice'] is int ? (activeFilters['maxPrice'] as int).toDouble() : activeFilters['maxPrice'] as double?;

      if (minPrice != null || maxPrice != null) {
        tempProducts = tempProducts.where((product) {
          final carPrice = double.tryParse(product.price);
          if (carPrice == null) return false;

          bool passesMin = minPrice == null || carPrice >= minPrice;
          bool passesMax = maxPrice == null || carPrice <= maxPrice;

          return passesMin && passesMax;
        }).toList();
      }
    }

    // إصدار حالة جديدة تحمل القائمة المفلترة والمعايير الحالية
    emit(currentState.copyWith(
      displayedProducts: tempProducts,
      currentSearchQuery: query,
      currentFilters: activeFilters,
    ));
  }
}