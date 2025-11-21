// abstract class AddCarState {}
//
// // الحالة الأولية أو الاستعداد لإرسال البيانات
// class AddCarInitial extends AddCarState {}
//
// // حالة التحميل أثناء إرسال البيانات إلى السيرفر
// class AddCarLoading extends AddCarState {}
//
// // حالة النجاح بعد إتمام النشر
// class AddCarSuccess extends AddCarState {
//   final String successMessage;
//   AddCarSuccess(this.successMessage);
// }
//
// // حالة الفشل مع رسالة الخطأ
// class AddCarError extends AddCarState {
//   final String errorMessage;
//   AddCarError(this.errorMessage);
// }
// lib/core/viewmodel/addcarvm/addcar_state.dart

import '../../model/provinces.dart';
import '../../model/brands.dart'; // 🚀 تم الاستيراد

// ------------------------------------------------------------------
// 🚀 الحالة الأساسية التي تحمل البيانات العامة (Lookups)
// ------------------------------------------------------------------
abstract class AddCarState {
  // القائمة الحقيقية للماركات المجلوبة من API
  final List<BrandModel> allBrands;

  // القوائم الثابتة التي يمكن أن تكون جزءاً من Lookups API
  final List<String> fuelTypes;
  final List<String> carStatuses;
  final List<String> engineNumbers;

  // قائمة المحافظات المحملة بنجاح.
  final List<ProvinceModel> allProvinces;

  final String? temporaryError;

  AddCarState({
    this.allProvinces = const [],
    this.allBrands = const [],
    this.fuelTypes = const [],
    this.carStatuses = const [],
    this.engineNumbers = const [],
    this.temporaryError,
  });
}

// ------------------------------------------------------------------
// الحالات الفعلية التي ترث الخصائص
// ------------------------------------------------------------------

// الحالة الأولية أو الاستعداد لإرسال البيانات
class AddCarInitial extends AddCarState {
  AddCarInitial({super.allProvinces, super.allBrands, super.fuelTypes, super.carStatuses, super.engineNumbers});
}

// حالة التحميل أثناء إرسال البيانات إلى السيرفر (لنشر السيارة)
class AddCarLoading extends AddCarState {
  // يجب أن تحمل البيانات القديمة لمنع ظهور شاشة بيضاء
  AddCarLoading({
    required super.allProvinces,
    required super.allBrands,
    required super.fuelTypes,
    required super.carStatuses,
    required super.engineNumbers,
  });
}

// حالة النجاح بعد إتمام النشر (يمكن أن تحمل المحافظات القديمة)
class AddCarSuccess extends AddCarState {
  final String successMessage;
  AddCarSuccess(this.successMessage, {
    required super.allProvinces,
    required super.allBrands,
    required super.fuelTypes,
    required super.carStatuses,
    required super.engineNumbers,
  });
}

// حالة الفشل مع رسالة الخطأ (يمكن أن تحمل المحافظات القديمة)
class AddCarError extends AddCarState {
  final String errorMessage;
  AddCarError(this.errorMessage, {
    required super.allProvinces,
    required super.allBrands,
    required super.fuelTypes,
    required super.carStatuses,
    required super.engineNumbers,
  });
}

// 🚀 حالة جديدة: لتحميل بيانات Lookups (المحافظات والماركات)
class AddCarLookupsLoading extends AddCarState {
  AddCarLookupsLoading({super.allProvinces, super.allBrands, super.fuelTypes, super.carStatuses, super.engineNumbers});
}

// 🚀 حالة جديدة: لحمل البيانات والجاهزية
class AddCarReady extends AddCarState {
  // يجب تمرير المحافظات المطلوبة عبر الباني
  AddCarReady({
    required super.allProvinces,
    required super.allBrands,
    required super.fuelTypes,
    required super.carStatuses,
    required super.engineNumbers,
  });

  // دالة copyWith أساسية للتعامل مع تحديثات البيانات الداخلية
  AddCarReady copyWith({
    List<ProvinceModel>? allProvinces,
    List<BrandModel>? allBrands,
    List<String>? fuelTypes,
    List<String>? carStatuses,
    List<String>? engineNumbers,
    String? temporaryError,
  }) {
    return AddCarReady(
      allProvinces: allProvinces ?? this.allProvinces,
      allBrands: allBrands ?? this.allBrands,
      fuelTypes: fuelTypes ?? this.fuelTypes,
      carStatuses: carStatuses ?? this.carStatuses,
      engineNumbers: engineNumbers ?? this.engineNumbers,
    );
  }
}