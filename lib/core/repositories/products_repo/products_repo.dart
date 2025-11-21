// // lib/core/repositories/products_repo/products_repo.dart
//
// import '../../../helpers/api_response_manager.dart';
// import '../../model/product.dart';
// import '../../model/provinces.dart';
// import '../../model/brands.dart'; // 🚀 استيراد موديل الماركات
//
// abstract class ProductsRepo {
//   Future<ApiResponseManager> loadProducts({
//     String? searchQuery,
//     Map<String, dynamic>? filters,
//   });
//
//   Future<ApiResponseManager> postProduct(Map<String, dynamic> carData);
//
//   // 🚀 الدالة التي تجلب قائمة المحافظات (تُستخدم في AddCarCubit)
//   Future<ApiResponseManager<List<ProvinceModel>>> fetchProvinces();
//
//   // 🚀 إضافة دالة جلب الماركات (مطلوبة لـ AddCarCubit)
//   Future<ApiResponseManager<List<BrandModel>>> fetchBrands();
//
//   // ** 🚀 الدالة المطلوبة لملف ProfileCubit **
//   Future<ApiResponseManager<List<ProductModel>>> fetchUserAddedProducts();
// }
// lib/core/repositories/products_repo/products_repo.dart (مُعدَّل)
// lib/core/repositories/products_repo/products_repo.dart (مُعدَّل)

import '../../../helpers/api_response_manager.dart';
import '../../model/product.dart';
import '../../model/provinces.dart';
import '../../model/brands.dart';
// ❌ إزالة استيراد car_lookups_model

abstract class ProductsRepo {
  Future<ApiResponseManager> loadProducts({
    String? searchQuery,
    Map<String, dynamic>? filters,
  });

  Future<ApiResponseManager> postProduct(Map<String, dynamic> carData);

  Future<ApiResponseManager<List<ProvinceModel>>> fetchProvinces();
  Future<ApiResponseManager<List<BrandModel>>> fetchBrands();

  // ❌ إزالة: Future<ApiResponseManager<CarLookupsModel>> fetchProductLookups();

  Future<ApiResponseManager<List<ProductModel>>> fetchUserAddedProducts();
}