// lib/core/repository/profile_repo.dart

import 'package:carzone/helpers/api_response_manager.dart';
import 'package:dio/dio.dart';

import '../../../helpers/http_manager.dart';
import '../../../helpers/network_exception_manager.dart';
import '../../../helpers/storage_manager.dart';
import '../../constants/api_route.dart';
import '../../enums/status_enum.dart';
import '../../model/product.dart';
import '../../model/users.dart';

abstract class ProfileRepository {
  // يجب تحديد نوع البيانات المتوقعة (UserProfile/User)
  Future<ApiResponseManager<User>> fetchUserProfile();
  Future<ApiResponseManager<List<ProductModel>>> fetchUserAddedCars();
  Future<ApiResponseManager> updateProfile(User user);
  // Future<ApiResponseManager> deleteCar(String carId);
}

class ProfileRepositoryImpl extends ProfileRepository {
  HttpManager _apiService = HttpManager.getInstance;
  StorageHelper _storageHelper = StorageHelper.getInstance;



  @override
  Future<ApiResponseManager<User>> fetchUserProfile() async {
    // يجب استخدام User model الذي لديك، وليس UserProfile إذا كانا مختلفين.
    // نفترض أنك تقصد مودل الـ User الذي أرسلته سابقًا.
    try {
      // 1. جلب الـ Token من التخزين (لإثبات المصادقة)
      final accessToken = _storageHelper.accessToken;
      if (accessToken == null) {
        return ApiResponseManager.failure(
          errorMessage: 'المستخدم غير مسجل الدخول.',
          status: ResponseStatus.failure,
        );
      }

      // إنشاء كائن User مؤقت فقط للحصول على الـ Headers (يُفضل الحصول على التوكن مباشرة)
      User tempUser = User(accessToken: accessToken);

      // 2. استدعاء API لجلب بيانات المستخدم الكاملة
      final Response response = await _apiService.getRequest(
        url: ApiRoute.REGISTER_URL, // تأكد من استخدام URL الصحيح لـ PROFILE_URL
        headers: tempUser.creatHeaders(),
      );

      // 3. التحقق من حالة الاستجابة وتنسيقها
      if (response.data != null && response.data is Map<String, dynamic>) {
        // نفترض أن دالة getRequest في HttpManager لا ترمي خطأ للـ Status Codes الناجحة
        // والبيانات المستلمة هي بيانات المستخدم
        final userData = User.fromJson(response.data as Map<String, dynamic>);

        return ApiResponseManager.success(
          data: userData,
          status: ResponseStatus.success,
        );
      }

      // في حالة النجاح (Success Code) لكن البيانات فارغة أو غير متوقعة
      return ApiResponseManager.failure(
        errorMessage: "تنسيق بيانات غير صالح أو فارغ.",
        status: ResponseStatus.failure,
      );

    } on DioError catch (e) {
      // التقاط أخطاء الشبكة (Timeout, 404, 500, إلخ)
      return ApiResponseManager.failure(
        errorMessage: NetWorkExceptionManager.validateException(e),
        status: ResponseStatus.failure,
      );
    } catch (e) {
      // التقاط أي أخطاء أخرى (مثل خطأ في التحويل)
      return ApiResponseManager.failure(
        errorMessage: "حدث خطأ غير متوقع: ${e.toString()}",
        status: ResponseStatus.failure,
      );
    }
  }

  // ... باقي الدوال (UnimplementedError)
  @override
  // Future<ApiResponseManager> deleteCar(String carId) async {
  //   try {
  //     final accessToken = _storageHelper.accessToken;
  //     if (accessToken == null) {
  //       return ApiResponseManager.failure(
  //         errorMessage: 'المستخدم غير مسجل الدخول.',
  //         status: ResponseStatus.failure,
  //       );
  //     }
  //
  //     // نفترض وجود ApiRoute.DELETE_CAR_URL/
  //     // نستخدم deleteRequest أو postProduct إذا كان API يتوقع ذلك.
  //     final Response res = await _apiService.apiServiceDelete(
  //       '${ApiRoute.PRODUCTS_URL}/$carId', // مثال: /api/products/123
  //       headers: User(accessToken: accessToken).creatHeaders(),
  //     );
  //
  //     if (res.statusCode == 200 || res.statusCode == 204) { // 204 No Content شائع للحذف
  //       return ApiResponseManager.success(data: null, status: ResponseStatus.success);
  //     }
  //
  //     return ApiResponseManager.failure(
  //       errorMessage: res.statusMessage ?? "فشل حذف السيارة.",
  //       status: ResponseStatus.failure,
  //     );
  //
  //   } on DioError catch (e) {
  //     return ApiResponseManager.failure(
  //       errorMessage: NetWorkExceptionManager.validateException(e),
  //       status: ResponseStatus.failure,
  //     );
  //   } catch (e) {
  //     return ApiResponseManager.failure(
  //       errorMessage: "خطأ غير متوقع أثناء الحذف: ${e.toString()}",
  //       status: ResponseStatus.failure,
  //     );
  //   }
  // }

  @override
  Future<ApiResponseManager<List<ProductModel>>> fetchUserAddedCars() async {
    // هنا يجب أن تعتمد ProfileRepository على ProductsRepo
    // لكن بما أن الكود السابق لم يظهر حقن ProductsRepo في ProfileRepositoryImpl،
    // سنقوم بتنفيذها هنا مباشرة باستخدام HttpManager كحل مؤقت،
    // ولكن الحل المعماري الأفضل هو حقن ProductsRepo.

    try {
      final accessToken = _storageHelper.accessToken;
      if (accessToken == null) {
        return ApiResponseManager.failure(
          errorMessage: 'المستخدم غير مسجل الدخول.',
          status: ResponseStatus.failure,
        );
      }

      // نفترض أن API المسار الخاص بالسيارات المضافة موجود
      final Response res = await _apiService.getRequest(
        url: ApiRoute.PRODUCTS_URL, // يجب تعريف هذا المسار
        headers: User(accessToken: accessToken).creatHeaders(),
      );

      if (res.data != null && res.data['data'] is List) {
        final List<dynamic> productsJson = res.data['data'];
        final List<ProductModel> cars = productsJson
            .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
            .toList();

        return ApiResponseManager.success(data: cars, status: ResponseStatus.success);
      }

      return ApiResponseManager.failure(
        errorMessage: "تنسيق بيانات السيارات المضافة غير صالح.",
        status: ResponseStatus.failure,
      );

    } on DioError catch (e) {
      return ApiResponseManager.failure(
        errorMessage: NetWorkExceptionManager.validateException(e),
        status: ResponseStatus.failure,
      );
    } catch (e) {
      return ApiResponseManager.failure(
        errorMessage: "خطأ غير متوقع في جلب السيارات: ${e.toString()}",
        status: ResponseStatus.failure,
      );
    }
  }

  @override
  Future<ApiResponseManager> updateProfile(User user) async {
    try {
      final accessToken = _storageHelper.accessToken;
      if (accessToken == null) {
        return ApiResponseManager.failure(
          errorMessage: 'المستخدم غير مسجل الدخول.',
          status: ResponseStatus.failure,
        );
      }

      // نفترض وجود ApiRoute.UPDATE_PROFILE_URL
       ApiResponseManager res = await _apiService.apiServicePost(
        ApiRoute.UBDATA_PRODUCTS_URL,
        headers: user.creatHeaders(), // يجب أن يحتوي user على التوكن
        data: user.toJson(), // إرسال البيانات المُحدَّثة
      );

      // إذا كان API يرجع رمز نجاح 200/201
      // يجب فحص منطق API الخاص بك هنا
      if (res.status == 200 || res.status == 201) {
        // إذا كان التحديث ناجحًا، يُفضل تحديث البيانات في التخزين المحلي
        // if (res.data != null) {
        //   await _storageHelper.saveUserData(res.data as Map<String, dynamic>);
        // }
        return ApiResponseManager.success(data: null, status: ResponseStatus.success);
      }

      // إذا فشل الطلب ولكن كان هناك استجابة من السيرفر (مثل 422)
      return ApiResponseManager.failure(
        errorMessage: res.errorMessage ?? "فشل تحديث الملف الشخصي.",
        status: ResponseStatus.failure,
      );

    } on DioError catch (e) {
      return ApiResponseManager.failure(
        errorMessage: NetWorkExceptionManager.validateException(e),
        status: ResponseStatus.failure,
      );
    } catch (e) {
      return ApiResponseManager.failure(
        errorMessage: "خطأ غير متوقع في التحديث: ${e.toString()}",
        status: ResponseStatus.failure,
      );
    }
  }
}