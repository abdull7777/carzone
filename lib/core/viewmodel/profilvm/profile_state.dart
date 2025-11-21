// lib/core/viewmodel/profilevm/profile_state.dart

import 'package:carzone/core/model/car_lookups_model.dart'; // تأكد من المسار الصحيح
import 'package:carzone/core/model/users.dart';

import '../../model/product.dart'; // تأكد من المسار الصحيح

abstract class ProfileState {}

/// الحالة الأولية قبل بدء أي عملية
class ProfileInitial extends ProfileState {}

/// حالة التحميل أثناء جلب البيانات أو الحفظ
class ProfileLoading extends ProfileState {}

/// حالة الخطأ في حال فشل التحميل أو الحفظ
class ProfileError extends ProfileState {
  final String message;
  ProfileError(this.message);
}

/// الحالة التي تحمل بيانات الملف الشخصي والسيارات المضافة
class ProfileLoaded extends ProfileState {
  // 1. إزالة 'late' وجعلها 'final' عادية
  final User userProfile;
  final List<ProductModel> addedCars;

  final bool isEditing;
  final bool isSaving;
  final bool justSaved;

  // 2. إضافة باني صريح يتطلب تمرير القيم
  ProfileLoaded({
    required this.userProfile, // مطلوب عند إنشاء الحالة
    required this.addedCars,    // مطلوب عند إنشاء الحالة
    this.isEditing = false,
    this.isSaving = false,
    this.justSaved = false,
  });

  // 3. دالة copyWith الآن تعمل بشكل صحيح
  ProfileLoaded copyWith({
    User? userProfile,
    List<ProductModel>? addedCars,
    bool? isEditing,
    bool? isSaving,
    bool? justSaved,
  }) {
    return ProfileLoaded(
      userProfile: userProfile ?? this.userProfile,
      addedCars: addedCars ?? this.addedCars,
      isEditing: isEditing ?? this.isEditing,
      isSaving: isSaving ?? this.isSaving,
      justSaved: justSaved ?? false,
    );
  }


}