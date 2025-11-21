// lib/core/repositories/products_repo/api_products.dart

import 'package:carzone/core/constants/api_route.dart';
import 'package:carzone/core/repositories/products_repo/products_repo.dart';
import 'package:carzone/helpers/api_response_manager.dart';
import 'package:carzone/helpers/http_manager.dart';
import 'package:dio/dio.dart';

import '../../../helpers/network_exception_manager.dart';
import '../../enums/status_enum.dart';
import '../../model/product.dart';
import '../../model/brands.dart';
import '../../model/provinces.dart';

class ApiProducts extends ProductsRepo {
  @override
  HttpManager _httpManager = HttpManager.getInstance;

  // -------------------------------------------------------------
  // 1. دالة خاصة لجلب الماركات وتحويلها إلى Map
  // -------------------------------------------------------------
  Future<Map<int, BrandModel>> _loadBrands() async {
    try {
      final response = await _httpManager.getRequest(url: ApiRoute.BRANDS_URL);
      if (response.statusCode == 200 && response.data != null) {
        if (response.data is List<dynamic>) {
          final List<dynamic> allBrands = response.data as List<dynamic>;
          final List<BrandModel> brandsList = allBrands.map((b) =>
              BrandModel.fromJson(b as Map<String, dynamic>)).toList();

          return {for (var brand in brandsList) brand.id: brand};
        }
      }
    } catch (e) {
      print('Error loading brands: $e');
    }
    return {};
  }

  // -------------------------------------------------------------
  // 2. تنفيذ دالة جلب الماركات (للاستخدام الخارجي)
  // -------------------------------------------------------------
  @override
  Future<ApiResponseManager<List<BrandModel>>> fetchBrands() async {
    try {
      final response = await _httpManager.getRequest(url: ApiRoute.BRANDS_URL);

      if (response.statusCode == 200 && response.data is List<dynamic>) {
        final List<dynamic> allBrands = response.data as List<dynamic>;
        final List<BrandModel> brandsList = allBrands.map((b) =>
            BrandModel.fromJson(b as Map<String, dynamic>)).toList();

        return ApiResponseManager.success(
            data: brandsList,
            status: ResponseStatus.success
        );
      }
      return ApiResponseManager.failure(errorMessage: 'Invalid API response format or empty data for brands.');

    } on DioException catch (e) {
      return ApiResponseManager.failure(
          errorMessage: NetWorkExceptionManager.validateException(e));
    } catch (e) {
      return ApiResponseManager.failure(
          errorMessage: e.toString(),
          status: ResponseStatus.failure
      );
    }
  }

  // -------------------------------------------------------------
  // 3. دالة خاصة لجلب المحافظات وتحويلها إلى Map
  // -------------------------------------------------------------
  Future<Map<int, ProvinceModel>> _loadProvincesAsMap() async {
    try {
      final response = await _httpManager.getRequest(url: ApiRoute.PROVINCES_URL);

      if (response.statusCode == 200 && response.data is List<dynamic>) {
        final List<dynamic> allProvinces = response.data as List<dynamic>;
        final List<ProvinceModel> provincesList = allProvinces.map((p) =>
            ProvinceModel.fromJson(p as Map<String, dynamic>)).toList();

        return {for (var province in provincesList) province.id: province};
      }
    } catch (e) {
      print('Error loading provinces as map: $e');
    }
    return {};
  }

  // -------------------------------------------------------------
  // 4. دالة جلب المحافظات (للاستخدام الخارجي)
  // -------------------------------------------------------------
  @override
  Future<ApiResponseManager<List<ProvinceModel>>> fetchProvinces() async {
    try {
      final response = await _httpManager.getRequest(url: ApiRoute.PROVINCES_URL);

      if (response.statusCode == 200 && response.data is List<dynamic>) {
        final List<dynamic> allProvinces = response.data as List<dynamic>;
        final List<ProvinceModel> provincesList = allProvinces.map((p) =>
            ProvinceModel.fromJson(p as Map<String, dynamic>)).toList();

        return ApiResponseManager.success(
            data: provincesList,
            status: ResponseStatus.success
        );
      }
      return ApiResponseManager.failure(errorMessage: 'Invalid API response format or empty data.');

    } on DioException catch (e) {
      return ApiResponseManager.failure(
          errorMessage: NetWorkExceptionManager.validateException(e));
    } catch (e) {
      return ApiResponseManager.failure(
          errorMessage: e.toString(),
          status: ResponseStatus.failure
      );
    }
  }

  // -------------------------------------------------------------
  // ❌ حذف تنفيذ دالة fetchProductLookups()
  // -------------------------------------------------------------

  // -------------------------------------------------------------
  // 5. دالة جلب منتجات المستخدم المُثرية
  // -------------------------------------------------------------
  @override
  Future<ApiResponseManager<List<ProductModel>>> fetchUserAddedProducts() async {
    try {
      // 1. جلب البيانات المرجعية (Lookups) بالتوازي
      final results = await Future.wait([
        _loadBrands(),
        _loadProvincesAsMap(),
      ]);

      final Map<int, BrandModel> brandsLookup = results[0] as Map<int, BrandModel>;
      final Map<int, ProvinceModel> provincesLookup = results[1] as Map<int, ProvinceModel>;

      // 2. استدعاء GET للمنتجات الخاصة بالمستخدم الحالي
      Response res = await _httpManager.getRequest(url: ApiRoute.PRODUCTS_URL);

      // 3. تحليل قائمة المنتجات
      if (res.data == null || res.data["data"] == null || res.data["data"] is! List) {
        return ApiResponseManager.failure(
            errorMessage: "لا توجد بيانات سيارات للمستخدم أو تنسيق غير صحيح.",
            status: ResponseStatus.failure
        );
      }

      List<dynamic> allProducts = res.data["data"] as List<dynamic>;

      // 4. إنشاء قائمة المنتجات وإثراءها
      List<ProductModel> enrichedProducts = allProducts.map((p) {
        final ProductModel product = ProductModel.fromJson(p as Map<String, dynamic>);

        final BrandModel? brand = product.brand ?? brandsLookup[product.brandId];
        final ProvinceModel? province = product.province ?? provincesLookup[product.provinceId];

        // نستخدم ProductModel جديداً (CopyWith) لإضافة الكائنات المُثرية
        return ProductModel(
          id: product.id,
          title: product.title,
          description: product.description,
          modelCar: product.modelCar,
          price: product.price,
          carStatus: product.carStatus,
          engineNumber: product.engineNumber,
          fuelType: product.fuelType,
          latitude: product.latitude,
          longitude: product.longitude,
          createdAt: product.createdAt,
          updatedAt: product.updatedAt,
          mainImageUrl: product.mainImageUrl,
          subImageUrl: product.subImageUrl,
          brand: brand,
          province: province,
        );
      }).toList();

      // 5. إرجاع النجاح مع القائمة المُثرية
      return ApiResponseManager<List<ProductModel>>.success(data: enrichedProducts, status: ResponseStatus.success);

    } on DioException catch (e) {
      // 6. معالجة أخطاء Dio
      return ApiResponseManager.failure(
          errorMessage: NetWorkExceptionManager.validateException(e));

    } catch (e) {
      // 7. معالجة الأخطاء العامة
      return ApiResponseManager.failure(
          errorMessage: e.toString(),
          status: ResponseStatus.failure
      );
    }
  }

  // -------------------------------------------------------------
  // 7. دالة جلب جميع المنتجات المُثرية (للكيوبت)
  // -------------------------------------------------------------
  @override
  Future<ApiResponseManager> loadProducts(
      {
        String? searchQuery,
        Map<String, dynamic>? filters,
      }
      ) async {
    try {
      // 1. جلب البيانات المرجعية وإنشاء خرائط البحث (Lookups)
      final results = await Future.wait([
        _loadBrands(),
        _loadProvincesAsMap(),
      ]);

      final Map<int, BrandModel> brandsLookup = results[0] as Map<int, BrandModel>;
      final Map<int, ProvinceModel> provincesLookup = results[1] as Map<int, ProvinceModel>;

      // 2. استدعاء GET للمنتجات
      Response res = await _httpManager.getRequest(url: ApiRoute.PRODUCTS_URL);

      // 3. تحليل قائمة المنتجات
      List<dynamic> allProducts = res.data["data"];

      // 4. إنشاء قائمة المنتجات وإثراءها
      List<ProductModel> enrichedProducts = allProducts.map((p) {
        final ProductModel product = ProductModel.fromJson(p);

        final BrandModel? brand = product.brand ?? brandsLookup[product.brandId];
        final ProvinceModel? province = product.province ?? provincesLookup[product.provinceId];

        return ProductModel(
          id: product.id,
          title: product.title,
          description: product.description,
          modelCar: product.modelCar,
          price: product.price,
          carStatus: product.carStatus,
          engineNumber: product.engineNumber,
          fuelType: product.fuelType,
          latitude: product.latitude,
          longitude: product.longitude,
          createdAt: product.createdAt,
          updatedAt: product.updatedAt,
          mainImageUrl: product.mainImageUrl,
          subImageUrl: product.subImageUrl,
          brand: brand,
          province: province,
        );
      }).toList();

      // 5. إرجاع النجاح مع القائمة المُثرية
      return ApiResponseManager<List<ProductModel>>.success(data: enrichedProducts, status: ResponseStatus.success);

    } on DioException catch (e) {
      return ApiResponseManager.failure(
          errorMessage: NetWorkExceptionManager.validateException(e));

    } catch (e) {
      return ApiResponseManager.failure(
          errorMessage: e.toString(),
          status: ResponseStatus.failure
      );
    }
  }

  // -------------------------------------------------------------
  // 8. دالة نشر منتج
  // -------------------------------------------------------------
  @override
  Future<ApiResponseManager> postProduct(Map<String, dynamic> carData) async {
    return await _httpManager.apiServicePost(ApiRoute.PRODUCTS_URL, data: carData);
  }
}