// lib/dialogs/change_password_dialog.dart
import 'package:carzone/core/theme/app_colors.dart';
import 'package:carzone/core/view/components/custom_outlined_button.dart';
import 'package:carzone/core/view/components/password_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_elevated_button.dart';
import 'custom_text_field.dart';

class ChangePasswordDialog extends StatefulWidget {
  const ChangePasswordDialog({Key? key}) : super(key: key);

  @override
  _ChangePasswordDialogState createState() => _ChangePasswordDialogState();
}

class _ChangePasswordDialogState extends State<ChangePasswordDialog> {
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmNewPasswordController = TextEditingController();

  bool _obscureOldPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmNewPassword = true;

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmNewPasswordController.dispose();
    super.dispose();
  }

  void _toggleOldPasswordVisibility() {
    setState(() {
      _obscureOldPassword = !_obscureOldPassword;
    });
  }

  void _toggleNewPasswordVisibility() {
    setState(() {
      _obscureNewPassword = !_obscureNewPassword;
    });
  }

  void _toggleConfirmNewPasswordVisibility() {
    setState(() {
      _obscureConfirmNewPassword = !_obscureConfirmNewPassword;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.primary,
      title: Center(child: Text('تغيير كلمة السر',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 32.sp),)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PasswordTextField(
              controller: _oldPasswordController,
              hintText: 'كلمة السر القديمة',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a password.';
                }
                if (value.length < 6) {
                  return 'Password must be at least 6 characters long.';
                }
                return null;
              },
            ),
            // CustomTextField(
            //   hintText: 'كلمة السر القديمة',
            //   controller: _oldPasswordController,
            //   obscureText: _obscureOldPassword,
            //   // onToggleVisibility: _toggleOldPasswordVisibility,
            // ),
            SizedBox(height: 16.h,),
            PasswordTextField(
              controller: _newPasswordController,
              hintText: 'كلمة السر الجديدة',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a password.';
                }
                if (value.length < 6) {
                  return 'Password must be at least 6 characters long.';
                }
                return null;
              },
            ),
            // CustomTextField(
            //   hintText: 'كلمة السر الجديدة',
            //   controller: _newPasswordController,
            //   obscureText: _obscureNewPassword,
            //   // onToggleVisibility: _toggleNewPasswordVisibility,
            // ),
            SizedBox(height: 16.h,),
            PasswordTextField(
              controller: _confirmNewPasswordController,
              hintText: 'تأكيد كلمة السر الجديدة',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a password.';
                }
                if (value.length < 6) {
                  return 'Password must be at least 6 characters long.';
                }
                return null;
              },
            ),
            // CustomTextField(
            //   hintText: 'تأكيد كلمة السر الجديدة',
            //   controller: _confirmNewPasswordController,
            //   obscureText: _obscureConfirmNewPassword,
            //   // onToggleVisibility: _toggleConfirmNewPasswordVisibility,
            // ),

          ],
        ),
      ),
      actions: [
        CustomElevatedButton(
          // padding: EdgeInsets.symmetric(horizontal: 16.w),
          text: 'حفظ',
          onPressed: () {
            // TODO: Implement password change logic here
            print('Old Pass: ${_oldPasswordController.text}, New Pass: ${_newPasswordController.text}');
            Navigator.pop(context); // Close the dialog
          },
        ),
      ],


    );
  }
}

// lib/dialogs/confirmation_dialog.dart
class ConfirmationDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirmButtonText;
  final Color confirmButtonColor;
  final VoidCallback onConfirm;

  const ConfirmationDialog({
    Key? key,
    required this.title,
    required this.message,
    required this.confirmButtonText,
    this.confirmButtonColor = Colors.red,
    required this.onConfirm,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [

        Row(
          children: [
            Expanded(
              child: CustomElevatedButton(
                text: confirmButtonText,
                backgroundColor: confirmButtonColor,
                onPressed: () {
                  onConfirm();
                  Navigator.pop(context, true); // Pass true on confirm
                },
              ),
            ),
            SizedBox(width: 16.w,),
            Expanded(
              child: CustomOutlinedButton(
                textColor: AppColors.mainColor,
                text: "الغاء",
              
                onPressed: () {
                  onConfirm();
                  Navigator.pop(context, true); // Pass true on confirm
                },
              ),
            ),


          ],
        ),
      ],
    );
  }
}



class CarCardddd extends StatelessWidget {
  final String carName;
  final String carPrice;
  final String carState;
  final String imageUrl;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const CarCardddd({
    Key? key,
    required this.carName,
    required this.carPrice,
    required this.carState,
    required this.imageUrl,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.0.h), // استخدام .h للارتفاع الرأسي
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)), // استخدام .r للـ radius
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0.r), // استخدام .r للـ radius
              child:Image.asset(
                imageUrl,
                height: 80.h, // ارتفاع ثابت للصورة
                width: 60.w,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 80.h,
                  width: 60.w,
                  color: Colors.grey[200],
                  child: const Icon(Icons.broken_image, color: Colors.grey),
                ),

              ),
            ),
          ),
          SizedBox(width: 10.w), // استخدام .w للمسافة الأفقية
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  carName,
                  style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold), // استخدام .sp لحجم الخط
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  carState,
                  style: TextStyle(fontSize: 14.sp), // استخدام .sp لحجم الخط
                ),
                // SizedBox(height: 4.h), // استخدام .h للمسافة الرأسية
                Text(
                  carPrice,
                  style: TextStyle(fontSize: 14.sp,), // استخدام .sp لحجم الخط
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.edit, color: Colors.blue, size: 24.sp), // استخدام .sp لحجم الأيقونة
            onPressed: onEdit,
          ),
          IconButton(
            icon: Icon(Icons.delete, color: Colors.red, size: 24.sp), // استخدام .sp لحجم الأيقونة
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}