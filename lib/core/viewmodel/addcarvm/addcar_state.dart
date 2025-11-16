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

import '../../model/provinces.dart'; // تأكد من المسار الصحيح لـ ProvinceModel

// ------------------------------------------------------------------
// 🚀 الحالة الأساسية التي تحمل البيانات العامة (المحافظات)
// ------------------------------------------------------------------
abstract class AddCarState {
  // قائمة المحافظات المحملة بنجاح. يتم الاحتفاظ بها عبر الحالات
  final List<ProvinceModel> allProvinces;

  // خاصية لحمل رسالة خطأ مؤقتة (لإظهار SnackBar دون تغيير الحالة الرئيسية)
  final String? temporaryError;

  AddCarState({
    this.allProvinces = const [],
    this.temporaryError,
  });
}

// ------------------------------------------------------------------
// الحالات الفعلية التي ترث الخصائص
// ------------------------------------------------------------------

// الحالة الأولية أو الاستعداد لإرسال البيانات
class AddCarInitial extends AddCarState {
  AddCarInitial({super.allProvinces});
}

// حالة التحميل أثناء إرسال البيانات إلى السيرفر (لنشر السيارة)
class AddCarLoading extends AddCarState {
  // يجب أن تحمل البيانات القديمة لمنع ظهور شاشة بيضاء
  AddCarLoading({required super.allProvinces});
}

// حالة النجاح بعد إتمام النشر (يمكن أن تحمل المحافظات القديمة)
class AddCarSuccess extends AddCarState {
  final String successMessage;
  AddCarSuccess(this.successMessage, {required super.allProvinces});
}

// حالة الفشل مع رسالة الخطأ (يمكن أن تحمل المحافظات القديمة)
class AddCarError extends AddCarState {
  final String errorMessage;
  AddCarError(this.errorMessage, {required super.allProvinces});
}

// 🚀 حالة جديدة: لتحميل بيانات Lookups (المحافظات)
class AddCarLookupsLoading extends AddCarState {
  AddCarLookupsLoading({super.allProvinces});
}

// 🚀 حالة جديدة: لحمل البيانات والجاهزية
class AddCarReady extends AddCarState {
  // يجب تمرير المحافظات المطلوبة عبر الباني
  AddCarReady({required super.allProvinces});

  // دالة copyWith أساسية للتعامل مع تحديثات البيانات الداخلية
  AddCarReady copyWith({
    List<ProvinceModel>? allProvinces,
    String? temporaryError,
  }) {
    return AddCarReady(
      allProvinces: allProvinces ?? this.allProvinces,
    );
  }
}