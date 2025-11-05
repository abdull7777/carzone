import '../../../helpers/api_response_manager.dart';

abstract class ProductsRepo {
  Future<ApiResponseManager> loadProducts();
  Future<ApiResponseManager> postProduct(Map<String, dynamic> carData);
}