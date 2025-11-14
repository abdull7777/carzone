// lib/core/viewmodel/profilevm/profile_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
// يجب التأكد من أن ProfileRepository تم استيراده بالاسم الصحيح
import '../../repositories/profile_repo/profilerepository.dart';
import 'profile_state.dart';
import '../../../helpers/api_response_manager.dart';
import '../../enums/status_enum.dart';
import '../../model/product.dart';
import '../../model/users.dart';

class ProfileCubit extends Cubit<ProfileState> {
  // حقن التبعيات (DIP)
  final ProfileRepository _profileRepo;

  // ProductsRepo لم يعد مستخدماً هنا مباشرة إذا كانت وظائفه حُقِنت في ProfileRepo
  // لكن إذا كنت تصر على استخدام ProductsRepo، فيجب تعديل الباني
  // بناءً على الكود السابق، سنفترض أننا نعتمد على ProfileRepository فقط للتبسيط
  ProfileCubit(this._profileRepo) : super(ProfileInitial());

  // إذا كنت تريد استخدام _productsRepo:
  // final ProductsRepo _productsRepo;
  // ProfileCubit(this._profileRepo, this._productsRepo) : super(ProfileInitial());

  // ======================================================
  // 1. دالة تحميل البيانات
  // ======================================================

  Future<void> loadProfileData() async {
    if (state is ProfileLoading) return;

    emit(ProfileLoading());

    try {
      // تنفيذ الطلبات المتوازية
      final results = await Future.wait([
        _profileRepo.fetchUserProfile(),     // يجلب ApiResponseManager<User>
        _profileRepo.fetchUserAddedCars(),   // يجلب ApiResponseManager<List<ProductModel>>
      ]);

      final userResult = results[0] as ApiResponseManager<User>;
      final carsResult = results[1] as ApiResponseManager<List<ProductModel>>;

      // تحليل النتائج: التحقق من نجاح كل طلب
      if (userResult.status == ResponseStatus.success && carsResult.status == ResponseStatus.success) {

        // التحقق من البيانات (للتأكد من أنها ليست null على الرغم من حالة النجاح)
        if (userResult.data == null || carsResult.data == null) {
          emit(ProfileError('خطأ: بيانات المستخدم أو السيارات فارغة.'));
          return;
        }

        emit(ProfileLoaded(userProfile: userResult.data!, addedCars: carsResult.data!,));

      } else {
        // جمع رسائل الخطأ من الطلبات الفاشلة
        String errorMessage = 'فشل جلب البيانات: ';
        if (userResult.status != ResponseStatus.success) {
          errorMessage += userResult.errorMessage ?? 'خطأ في بيانات المستخدم. ';
        }
        if (carsResult.status != ResponseStatus.success) {
          errorMessage += carsResult.errorMessage ?? 'خطأ في بيانات السيارات. ';
        }

        emit(ProfileError(errorMessage));
      }

    } catch (e) {
      // التقاط الاستثناءات العامة
      emit(ProfileError('خطأ داخلي أثناء التحميل: ${e.toString()}'));
    }
  }

  // ======================================================
  // 2. دالة حفظ التغييرات (Update)
  // ======================================================

  Future<void> saveProfile(User updatedUser) async {
    if (state is! ProfileLoaded) return;
    final currentState = state as ProfileLoaded;

    try {
      // إصدار حالة التحميل (لإظهار مؤشر حفظ في الـ UI)
      emit(currentState.copyWith(isSaving: true));

      final result = await _profileRepo.updateProfile(updatedUser);

      if (result.status == ResponseStatus.success) {
        // تحديث الحالة بالبيانات الجديدة وإغلاق وضع التعديل والحفظ
        emit(currentState.copyWith(
          userProfile: updatedUser,
          isEditing: false,
          isSaving: false,
          justSaved: true,
        ));
      } else {
        // فشل الحفظ، إظهار رسالة الخطأ والعودة إلى حالة العرض
        emit(ProfileError(result.errorMessage ?? 'فشل حفظ الملف الشخصي.'));
        // العودة إلى الحالة السابقة مع إيقاف مؤشر الحفظ
        emit(currentState.copyWith(isSaving: false));
      }
    } catch (e) {
      emit(ProfileError('خطأ غير متوقع أثناء الحفظ: ${e.toString()}'));
      emit(currentState.copyWith(isSaving: false));
    }
  }


  // ======================================================
  // 3. دالة حذف السيارة (Delete)
  // ======================================================

  // Future<void> deleteUserCar(String productId) async {
  //   if (state is! ProfileLoaded) return;
  //   final currentState = state as ProfileLoaded;
  //
  //   // يمكن إضافة حالة مؤقتة هنا مثل: emit(currentState.copyWith(isDeleting: true))
  //
  //   try {
  //     // استخدام ProfileRepository لحذف السيارة
  //     final result = await _profileRepo.deleteCar(productId);
  //
  //     if (result.status == ResponseStatus.success) {
  //       // تحديث القائمة محلياً بعد نجاح الحذف
  //       final updatedCars = currentState.addedCars.where((car) => car.id.toString() != productId).toList();
  //
  //       emit(currentState.copyWith(
  //         addedCars: updatedCars,
  //         // isDeleting: false
  //       ));
  //
  //     } else {
  //       // فشل الحذف، إظهار رسالة الخطأ
  //       emit(ProfileError(result.errorMessage ?? 'فشل حذف السيارة.'));
  //       emit(currentState); // العودة للحالة الأصلية
  //     }
  //   } catch (e) {
  //     emit(ProfileError('خطأ غير متوقع أثناء الحذف: ${e.toString()}'));
  //     emit(currentState);
  //   }
  // }

  // ======================================================
  // 4. دالة التحكم بالتعديل (View Logic)
  // ======================================================

  void toggleEditMode(bool isEditing) {
    if (state is ProfileLoaded) {
      emit((state as ProfileLoaded).copyWith(isEditing: isEditing));
    }
  }
}