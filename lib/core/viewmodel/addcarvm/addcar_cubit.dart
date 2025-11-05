import 'package:carzone/core/viewmodel/addcarvm/addcar_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../helpers/api_response_manager.dart';
import '../../enums/status_enum.dart';
import '../../repositories/products_repo/products_repo.dart';

class AddCarCubit extends Cubit<AddCarState> {
  // الحالة الأولية هي AddCarInitial
  AddCarCubit() : super(AddCarInitial());

  // الدالة المسؤولة عن إرسال البيانات
  void addCar(ProductsRepo repo, Map<String, dynamic> carData) async {

    // 1. إصدار حالة التحميل
    emit(AddCarLoading());

    try {
      // 2. استدعاء دالة النشر في الـ Repository (postProduct)
      ApiResponseManager result = await repo.postProduct(carData);

      // 3. تحليل النتيجة
      if (result.status == ResponseStatus.success) {
        // في حالة النجاح
        emit(AddCarSuccess("تم نشر إعلان السيارة بنجاح!"));
      } else {
        // في حالة الفشل (من السيرفر أو الشبكة)
        emit(AddCarError(result.errorMessage ?? "حدث خطأ غير معروف أثناء النشر."));
      }
    } catch (e) {
      // في حالة أي استثناء غير مُعالَج (مثل خطأ في التهيئة)
      emit(AddCarError("خطأ داخلي: ${e.toString()}"));
    }
  }
}