// lib/core/repositories/products_repo/products_repo.dart

import '../../../helpers/api_response_manager.dart';
import '../../model/product.dart'; // نحتاج لاستيراد ProductModel لتحديد نوع الإرجاع

abstract class ProductsRepo {
  Future<ApiResponseManager> loadProducts({
    String? searchQuery,
    Map<String, dynamic>? filters,
  });

  Future<ApiResponseManager> postProduct(Map<String, dynamic> carData);

  // ** 🚀 الدالة المطلوبة لملف ProfileCubit **
  Future<ApiResponseManager<List<ProductModel>>> fetchUserAddedProducts();
}