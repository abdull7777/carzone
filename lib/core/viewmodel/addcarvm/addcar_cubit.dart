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

// import 'package:carzone/core/viewmodel/addcarvm/addcar_state.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../helpers/api_response_manager.dart';
// import '../../enums/status_enum.dart';
// import '../../model/provinces.dart';
// import '../../repositories/products_repo/products_repo.dart';
//
// class AddCarCubit extends Cubit<AddCarState> {
//   // 🚀 حقن التبعية (Dependency Injection)
//   final ProductsRepo _productsRepo;
//
//   // ⚠️ يجب تعديل الباني في main.dart ليمرر ProductsRepo
//   AddCarCubit(this._productsRepo) : super(AddCarInitial());
//
//   // ------------------------------------------------------
//   // 🚀 1. دالة جلب المحافظات (تُستدعى عند فتح الشاشة)
//   // ------------------------------------------------------
//   Future<void> loadProvinces() async {
//     // إذا كانت البيانات محملة بالفعل (في أي حالة)، لا تعاود التحميل
//     if (state.allProvinces.isNotEmpty) return;
//
//     emit(AddCarLookupsLoading()); // حالة التحميل للمحافظات
//
//     final result = await _productsRepo.fetchProvinces();
//
//     if (result.status == ResponseStatus.success && result.data != null) {
//       // نجاح جلب المحافظات، الانتقال إلى حالة الجاهزية
//       // final List<ProvinceModel> provinces = result.data! as List<ProvinceModel>;
//       final List<ProvinceModel> provinces = result.data!;
//       emit(AddCarReady(allProvinces: provinces));
//     } else {
//       // فشل جلب المحافظات، يجب إصدار خطأ (قد يُطلب من المستخدم إعادة المحاولة)
//       emit(AddCarError(
//           result.errorMessage ?? 'فشل جلب قائمة المحافظات الأساسية.',
//           allProvinces: state.allProvinces
//       ));
//       // العودة لحالة أولية فارغة أو المحاولة مرة أخرى حسب تصميم الـ UI
//       emit(AddCarInitial());
//     }
//   }
//
//   // ------------------------------------------------------
//   // 2. دالة إرسال السيارة
//   // ------------------------------------------------------
//   // ⚠️ تم إزالة ProductsRepo من المُعاملات واستخدام المحقون في الباني
//   void addCar(Map<String, dynamic> carData) async {
//
//     // يجب أن تكون الحالة الحالية هي AddCarReady
//     if (state is! AddCarReady && state.allProvinces.isEmpty) {
//       emit(AddCarError("الرجاء انتظار تحميل البيانات الأساسية أولاً.", allProvinces: state.allProvinces));
//       return;
//     }
//
//     // 1. إصدار حالة التحميل
//     emit(AddCarLoading(allProvinces: state.allProvinces));
//
//     try {
//       // 2. استدعاء دالة النشر في الـ Repository
//       ApiResponseManager result = await _productsRepo.postProduct(carData); // استخدام _productsRepo
//
//       // 3. تحليل النتيجة
//       if (result.status == ResponseStatus.success) {
//         // في حالة النجاح، العودة لحالة الجاهزية مع رسالة نجاح
//         emit(AddCarSuccess(
//             "تم نشر إعلان السيارة بنجاح!",
//             allProvinces: state.allProvinces
//         ));
//         // العودة إلى حالة الجاهزية بعد النجاح لتتمكن الشاشة من التفاعل
//         emit(AddCarReady(allProvinces: state.allProvinces));
//
//       } else {
//         // في حالة الفشل (من السيرفر أو الشبكة)
//         emit(AddCarError(
//             result.errorMessage ?? "حدث خطأ غير معروف أثناء النشر.",
//             allProvinces: state.allProvinces
//         ));
//         // العودة إلى حالة الجاهزية
//         emit(AddCarReady(allProvinces: state.allProvinces));
//       }
//     } catch (e) {
//       // في حالة أي استثناء غير مُعالَج
//       emit(AddCarError(
//           "خطأ داخلي: ${e.toString()}",
//           allProvinces: state.allProvinces
//       ));
//       emit(AddCarReady(allProvinces: state.allProvinces));
//     }
//   }
// }
// lib/core/viewmodel/addcarvm/addcar_cubit.dart (مُعدَّل)

// lib/core/viewmodel/addcarvm/addcar_cubit.dart

import 'package:carzone/core/model/brands.dart';
import 'package:carzone/core/viewmodel/addcarvm/addcar_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../helpers/api_response_manager.dart';
import '../../enums/status_enum.dart';
import '../../model/provinces.dart';
import '../../repositories/products_repo/products_repo.dart';

class AddCarCubit extends Cubit<AddCarState> {
  final ProductsRepo _productsRepo;

  // 🚀 القوائم الثابتة التي تم إرجاعها لضمان عمل الواجهة
  static const List<String> _localFuelTypes = ['بترول', 'غاز', 'ديزل', 'هايبرد', 'كهرباء'];
  static const List<String> _localCarStatuses = ['جديدة', 'مستعملة', 'مصدومة'];
  static const List<String> _localEngineNumbers = ['4', '6', '8', '+8'];

  AddCarCubit(this._productsRepo) : super(AddCarInitial());

  // ------------------------------------------------------
  // 1. دالة جلب البيانات الأساسية (طلبان متوازيان: ماركات ومحافظات)
  // ------------------------------------------------------
  Future<void> loadLookups() async {
    // التحقق يتم فقط للماركات والمحافظات
    if (state.allProvinces.isNotEmpty && state.allBrands.isNotEmpty) return;

    emit(AddCarLookupsLoading());

    try {
      // 1. تنفيذ طلبين متوازيين فقط (الماركات والمحافظات)
      final results = await Future.wait([
        _productsRepo.fetchProvinces(),
        _productsRepo.fetchBrands(),
      ]);

      final provincesResult = results[0] as ApiResponseManager<List<ProvinceModel>>;
      final brandsResult = results[1] as ApiResponseManager<List<BrandModel>>;

      // التحقق من نجاح جميع الطلبات
      if (provincesResult.status == ResponseStatus.success &&
          brandsResult.status == ResponseStatus.success) {

        final List<ProvinceModel> provinces = provincesResult.data ?? [];
        final List<BrandModel> brands = brandsResult.data ?? [];

        // الانتقال إلى حالة الجاهزية مع البيانات المجلوبة + الثوابت
        emit(AddCarReady(
          allProvinces: provinces,
          allBrands: brands,
          fuelTypes: _localFuelTypes,
          carStatuses: _localCarStatuses,
          engineNumbers: _localEngineNumbers,
        ));
      } else {
        // فشل جلب أي جزء (الماركات أو المحافظات)
        String errorMessage = 'فشل جلب البيانات الأساسية (الماركات أو المحافظات).';
        emit(AddCarError(errorMessage, allProvinces: state.allProvinces, allBrands: state.allBrands, fuelTypes: _localFuelTypes, carStatuses: _localCarStatuses, engineNumbers: _localEngineNumbers));
        emit(AddCarInitial(allProvinces: state.allProvinces, allBrands: state.allBrands, fuelTypes: _localFuelTypes, carStatuses: _localCarStatuses, engineNumbers: _localEngineNumbers));
      }

    } catch (e) {
      emit(AddCarError("خطأ داخلي أثناء جلب البيانات: ${e.toString()}", allProvinces: state.allProvinces, allBrands: state.allBrands, fuelTypes: _localFuelTypes, carStatuses: _localCarStatuses, engineNumbers: _localEngineNumbers));
      emit(AddCarInitial(allProvinces: state.allProvinces, allBrands: state.allBrands, fuelTypes: _localFuelTypes, carStatuses: _localCarStatuses, engineNumbers: _localEngineNumbers));
    }
  }

  // ------------------------------------------------------
  // 2. دالة إرسال السيارة
  // ------------------------------------------------------
  void addCar(Map<String, dynamic> carData) async {
    if (state is! AddCarReady) {
      emit(AddCarError("الرجاء انتظار تحميل البيانات الأساسية أولاً.", allProvinces: state.allProvinces, allBrands: state.allBrands, fuelTypes: state.fuelTypes, carStatuses: state.carStatuses, engineNumbers: state.engineNumbers));
      return;
    }
    final currentState = state as AddCarReady;

    emit(AddCarLoading(
      allProvinces: currentState.allProvinces,
      allBrands: currentState.allBrands,
      fuelTypes: currentState.fuelTypes,
      carStatuses: currentState.carStatuses,
      engineNumbers: currentState.engineNumbers,
    ));

    try {
      ApiResponseManager result = await _productsRepo.postProduct(carData);

      if (result.status == ResponseStatus.success) {
        emit(AddCarSuccess(
          "تم نشر إعلان السيارة بنجاح!",
          allProvinces: currentState.allProvinces,
          allBrands: currentState.allBrands,
          fuelTypes: currentState.fuelTypes,
          carStatuses: currentState.carStatuses,
          engineNumbers: currentState.engineNumbers,
        ));
        emit(AddCarReady(
          allProvinces: currentState.allProvinces,
          allBrands: currentState.allBrands,
          fuelTypes: currentState.fuelTypes,
          carStatuses: currentState.carStatuses,
          engineNumbers: currentState.engineNumbers,
        ));

      } else {
        emit(AddCarError(
          result.errorMessage ?? "حدث خطأ غير معروف أثناء النشر.",
          allProvinces: currentState.allProvinces,
          allBrands: currentState.allBrands,
          fuelTypes: currentState.fuelTypes,
          carStatuses: currentState.carStatuses,
          engineNumbers: currentState.engineNumbers,
        ));
        emit(AddCarReady(
          allProvinces: currentState.allProvinces,
          allBrands: currentState.allBrands,
          fuelTypes: currentState.fuelTypes,
          carStatuses: currentState.carStatuses,
          engineNumbers: currentState.engineNumbers,
        ));
      }
    } catch (e) {
      emit(AddCarError(
        "خطأ داخلي: ${e.toString()}",
        allProvinces: currentState.allProvinces,
        allBrands: currentState.allBrands,
        fuelTypes: currentState.fuelTypes,
        carStatuses: currentState.carStatuses,
        engineNumbers: currentState.engineNumbers,
      ));
      emit(AddCarReady(
        allProvinces: currentState.allProvinces,
        allBrands: currentState.allBrands,
        fuelTypes: currentState.fuelTypes,
        carStatuses: currentState.carStatuses,
        engineNumbers: currentState.engineNumbers,
      ));
    }
  }
}