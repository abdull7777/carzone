abstract class AddCarState {}

// الحالة الأولية أو الاستعداد لإرسال البيانات
class AddCarInitial extends AddCarState {}

// حالة التحميل أثناء إرسال البيانات إلى السيرفر
class AddCarLoading extends AddCarState {}

// حالة النجاح بعد إتمام النشر
class AddCarSuccess extends AddCarState {
  final String successMessage;
  AddCarSuccess(this.successMessage);
}

// حالة الفشل مع رسالة الخطأ
class AddCarError extends AddCarState {
  final String errorMessage;
  AddCarError(this.errorMessage);
}