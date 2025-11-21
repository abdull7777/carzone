import 'package:carzone/core/constants/api_route.dart';
import 'package:carzone/helpers/api_response_manager.dart';
import 'package:carzone/helpers/http_manager.dart';
import 'package:carzone/helpers/firebase_auth.dart';
import 'package:carzone/helpers/storage_manager.dart';
import 'package:carzone/core/model/users.dart';
import 'package:carzone/core/viewmodel/authvm/auth_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

import '../../enums/status_enum.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit():super(NotAuthroized());
  AppFirebaseAuth appFirebaseAuth=AppFirebaseAuth.getInstance;
  HttpManager _apiService=HttpManager.getInstance;
  StorageHelper _storageHelper=StorageHelper.getInstance;
  GetStorage box=GetStorage();
  loginByGoogle(){
    appFirebaseAuth.loginBYGmail();
  }
  Future<ApiResponseManager> login({required String email,required String password})async{
    // 1. تغيير الحالة إلى "جاري المصادقة"
    emit(Authenticating());

    // 2. إعداد بيانات الطلب
    // ملاحظة: User class غير موجود هنا، نفترض أنه يوفر الدوال المطلوبة
    // يرجى التأكد من مسارات الاستيراد الصحيحة لـ User
    User u=User(email:email,password:password);

    // 3. استدعاء الـ API
    ApiResponseManager res = await _apiService.apiServicePost(
        ApiRoute.LOGIN_URL,
        headers: u.creatHeaders(), // نفترض أن هذه الدالة ترجع Map<String, dynamic>?
        data:u.loginJSONN() // نفترض أن هذه الدالة ترجع Map<String, dynamic>
    );

    // 4. معالجة الاستجابة وتغيير الحالة
    if (res.status == ResponseStatus.success && res.data != null) {
      // نفترض أن res.data هو Map<String, dynamic> يحتوي على بيانات المستخدم والـ Tokens

      // أ. تخزين البيانات في GetStorage عبر StorageHelper
      // يجب أن نتحقق أن res.data هو بالفعل Map<String, dynamic>
      if(res.data is Map<String, dynamic>){
        await _storageHelper.saveUserData(res.data as Map<String, dynamic>);

        // ب. تغيير الحالة إلى "تم المصادقة"
        emit(Authenticated());
      } else {
        // إذا كانت البيانات غير متوقعة، اعتبرها فشل
        emit(NotAuthroized());
        return ApiResponseManager.failure(errorMessage: "خطأ في تنسيق البيانات المستلمة من السيرفر.");
      }
    } else {
      // إذا فشل الاتصال، عد إلى حالة "غير مُصرح به"
      emit(NotAuthroized());
    }

    return res;
  }
  // دالة التسجيل (Register)
  Future<ApiResponseManager> register({
    required String Name,
    required String phone,
    required String email,
    required String password,
  }) async {
    // 1. تغيير الحالة إلى "جاري المصادقة"
    emit(Authenticating());

    // 2. إعداد بيانات الطلب للتسجيل
    // نفترض أن User class يوفر دالة registerJSONN() لإنشاء جسم طلب التسجيل
    User newUser = User(
      name: Name,
      phone:phone ,
      email: email,
      password: password,
    );

    // 3. استدعاء الـ API (نفترض وجود ApiRoute.REGISTER_URL)
    ApiResponseManager res = await _apiService.apiServicePost(
      ApiRoute.REGISTER_URL,
      headers: newUser.creatHeaders(), // استخدام نفس الرؤوس إذا لزم الأمر
      data: newUser.toJson(), // نفترض هذه الدالة لإنشاء جسم الطلب
    );

    // 4. معالجة الاستجابة
    if (res.status == ResponseStatus.success && res.data != null) {
      if(res.data is Map<String, dynamic>){
        // أ. تخزين بيانات المستخدم (عادةً API التسجيل يرجع نفس الـ Tokens)
        await _storageHelper.saveUserData(res.data as Map<String, dynamic>);

        // ب. تغيير الحالة إلى "تم المصادقة"
        emit(Authenticated());
      } else {
        // خطأ في تنسيق البيانات
        emit(NotAuthroized());
        return ApiResponseManager.failure(errorMessage: "خطأ في تنسيق البيانات المستلمة من السيرفر.");
      }
    } else {
      // فشل الاتصال/التسجيل، العودة إلى حالة عدم المصادقة
      emit(NotAuthroized());
    }

    return res;
  }
  // دالة التحقق من تسجيل الدخول (استخدم StorageHelper)
  bool isLogged(){
    // الاعتماد على StorageHelper لقراءة الـ accessToken
    return _storageHelper.accessToken != null;
  }

  // دالة للتحقق من حالة المصادقة عند بدء التشغيل
  void checkAuthStatus() {
    // 🚀 تحسين: تجنب إصدار الحالة إذا كانت صحيحة بالفعل
    final bool loggedIn = isLogged();

    if (loggedIn && state is! Authenticated) {
      emit(Authenticated());
    } else if (!loggedIn && state is! NotAuthroized) {
      emit(NotAuthroized());
    }
  }
}