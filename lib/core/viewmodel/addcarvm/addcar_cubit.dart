// import 'package:carzone/core/viewmodel/addcarvm/addcar_state.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../../../helpers/api_response_manager.dart';
// import '../../enums/status_enum.dart';
// import '../../repositories/products_repo/products_repo.dart';
//
// class AddCarCubit extends Cubit<AddCarState> {
//   // الحالة الأولية هي AddCarInitial
//   AddCarCubit() : super(AddCarInitial());
//
//   // الدالة المسؤولة عن إرسال البيانات
//   void addCar(ProductsRepo repo, Map<String, dynamic> carData) async {
//
//     // 1. إصدار حالة التحميل
//     emit(AddCarLoading());
//
//     try {
//       // 2. استدعاء دالة النشر في الـ Repository (postProduct)
//       ApiResponseManager result = await repo.postProduct(carData);
//
//       // 3. تحليل النتيجة
//       if (result.status == ResponseStatus.success) {
//         // في حالة النجاح
//         emit(AddCarSuccess("تم نشر إعلان السيارة بنجاح!"));
//       } else {
//         // في حالة الفشل (من السيرفر أو الشبكة)
//         emit(AddCarError(result.errorMessage ?? "حدث خطأ غير معروف أثناء النشر."));
//       }
//     } catch (e) {
//       // في حالة أي استثناء غير مُعالَج (مثل خطأ في التهيئة)
//       emit(AddCarError("خطأ داخلي: ${e.toString()}"));
//     }
//   }
// }
// lib/core/viewmodel/addcarvm/addcar_cubit.dart

import 'package:carzone/core/viewmodel/addcarvm/addcar_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/api_response_manager.dart';
import '../../enums/status_enum.dart';
import '../../model/provinces.dart';
import '../../repositories/products_repo/products_repo.dart';

class AddCarCubit extends Cubit<AddCarState> {
  // 🚀 حقن التبعية (Dependency Injection)
  final ProductsRepo _productsRepo;

  // ⚠️ يجب تعديل الباني في main.dart ليمرر ProductsRepo
  AddCarCubit(this._productsRepo) : super(AddCarInitial());

  // ------------------------------------------------------
  // 🚀 1. دالة جلب المحافظات (تُستدعى عند فتح الشاشة)
  // ------------------------------------------------------
  Future<void> loadProvinces() async {
    // إذا كانت البيانات محملة بالفعل (في أي حالة)، لا تعاود التحميل
    if (state.allProvinces.isNotEmpty) return;

    emit(AddCarLookupsLoading()); // حالة التحميل للمحافظات

    final result = await _productsRepo.fetchProvinces();

    if (result.status == ResponseStatus.success && result.data != null) {
      // نجاح جلب المحافظات، الانتقال إلى حالة الجاهزية
      // final List<ProvinceModel> provinces = result.data! as List<ProvinceModel>;
      final List<ProvinceModel> provinces = result.data!;
      emit(AddCarReady(allProvinces: provinces));
    } else {
      // فشل جلب المحافظات، يجب إصدار خطأ (قد يُطلب من المستخدم إعادة المحاولة)
      emit(AddCarError(
          result.errorMessage ?? 'فشل جلب قائمة المحافظات الأساسية.',
          allProvinces: state.allProvinces
      ));
      // العودة لحالة أولية فارغة أو المحاولة مرة أخرى حسب تصميم الـ UI
      emit(AddCarInitial());
    }
  }

  // ------------------------------------------------------
  // 2. دالة إرسال السيارة
  // ------------------------------------------------------
  // ⚠️ تم إزالة ProductsRepo من المُعاملات واستخدام المحقون في الباني
  void addCar(Map<String, dynamic> carData) async {

    // يجب أن تكون الحالة الحالية هي AddCarReady
    if (state is! AddCarReady && state.allProvinces.isEmpty) {
      emit(AddCarError("الرجاء انتظار تحميل البيانات الأساسية أولاً.", allProvinces: state.allProvinces));
      return;
    }

    // 1. إصدار حالة التحميل
    emit(AddCarLoading(allProvinces: state.allProvinces));

    try {
      // 2. استدعاء دالة النشر في الـ Repository
      ApiResponseManager result = await _productsRepo.postProduct(carData); // استخدام _productsRepo

      // 3. تحليل النتيجة
      if (result.status == ResponseStatus.success) {
        // في حالة النجاح، العودة لحالة الجاهزية مع رسالة نجاح
        emit(AddCarSuccess(
            "تم نشر إعلان السيارة بنجاح!",
            allProvinces: state.allProvinces
        ));
        // العودة إلى حالة الجاهزية بعد النجاح لتتمكن الشاشة من التفاعل
        emit(AddCarReady(allProvinces: state.allProvinces));

      } else {
        // في حالة الفشل (من السيرفر أو الشبكة)
        emit(AddCarError(
            result.errorMessage ?? "حدث خطأ غير معروف أثناء النشر.",
            allProvinces: state.allProvinces
        ));
        // العودة إلى حالة الجاهزية
        emit(AddCarReady(allProvinces: state.allProvinces));
      }
    } catch (e) {
      // في حالة أي استثناء غير مُعالَج
      emit(AddCarError(
          "خطأ داخلي: ${e.toString()}",
          allProvinces: state.allProvinces
      ));
      emit(AddCarReady(allProvinces: state.allProvinces));
    }
  }
}