import 'package:carzone/core/enums/status_enum.dart';
import 'package:carzone/core/theme/app_colors.dart';
import 'package:carzone/core/viewmodel/authvm/auth_cubit.dart';
import 'package:carzone/core/viewmodel/authvm/auth_state.dart';
import 'package:carzone/helpers/api_response_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../components/custom_button.dart';
import '../components/custom_elevated_button.dart';
import '../components/custom_outlined_button.dart';
import '../components/custom_text_field.dart';
import '../components/google_login.dart';
import '../components/password_text_field.dart';
import '../components/textapp.dart';
class RegisterScreen extends StatelessWidget {
   RegisterScreen({super.key});
  final _formKey = GlobalKey<FormState>(); // مفتاح لإدارة حالة النموذج
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
    return BlocConsumer<AuthCubit,AuthState>(
        listener:(context,state){
          if(state is Authenticated){
            Navigator.of(context).pushReplacementNamed('/profile');
          }
          else if(state is AuthError)
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Login Failed: ${state.message}')),
            );
        },
        builder: (context,state){
          final isAuthenticating = state is Authenticating;
         return Scaffold(
            body: SingleChildScrollView(
              child: Form(
                key:_formKey ,
                child: Column(

                  mainAxisAlignment: MainAxisAlignment.start,
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    TextApp(title: "انضم الينا!",
                      subtitle2: "تسجيل دخول",
                      subtitle: " لديك حساب ؟ ",

                    ),
                    Gap(10.h),

                    GoogleLogin(
                      onPressed: isAuthenticating ? null : (){
                        authCubit.loginByGoogle();
                      },

                    ),
                    Gap(10.h),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.only(right: 10.w),
                            child: Divider(thickness: 1.h, color: AppColors.mainColor),
                          ),
                        ),
                        Text(
                          'أو',
                          style: TextStyle(color: Colors.grey, fontSize: 16.sp),
                        ),
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.only(left: 10.w),
                            child: Divider(thickness: 1.h, color: AppColors.mainColor),
                          ),
                        ),
                      ],
                    ),
                    Gap(10.h),

                    Container(
                      width: 97.w,
                      height: 97.h,
                      decoration: BoxDecoration(
                        color: AppColors.backgrondcolor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.person_outline,
                        size: 56,
                        color: AppColors.textColor,
                      ),
                    ),
                    Gap(10.h),
                    CustomTextField(
                      controller: _nameController,
                      hintText: 'الاسم',
                      icon: Icons.person_outline,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name.';
                        }
                        return null;
                      },
                    ),
                    Gap(10.h),              CustomTextField(
                      controller: _emailController,
                      hintText: 'البريد',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email.';
                        }
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                          return 'Please enter a valid email address.';
                        }
                        return null;
                      },
                    ),
                    Gap(10.h),
                    CustomTextField(
                      controller: _phoneController,
                      hintText: 'الهاتف',
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your phone number.';
                        }
                        // يمكنك إضافة تحقق regex لرقم الهاتف إذا لزم الأمر
                        return null;
                      },
                    ),
                    Gap(10.h),
                    PasswordTextField(
                      controller: _passwordController,
                      hintText: 'كلمة السر',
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
                    Gap(10.h),
                    PasswordTextField(
                      controller: _confirmPasswordController,
                      hintText: 'تاكيد كلمة السر',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password.';
                        }
                        if (value != _passwordController.text) {
                          return 'Passwords do not match.';
                        }
                        return null;
                      },
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 20.h),
                      child: CustomElevatedButton(
                        // text: " انشاء حساب",
                        onPressed: isAuthenticating ? null : ()async{
                          if(_formKey.currentState!.validate()){
                            ApiResponseManager result=await authCubit.register(
                                Name: _nameController.text,
                                phone: _phoneController.text,
                                email:_emailController.text,
                                password: _passwordController.text);

                            if(result.status !=ResponseStatus.success){
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(result.errorMessage ?? 'فشل غير متوقع في تسجيل الدخول.'),
                                  backgroundColor: Colors.red,
                                ),
                              );

                            }

                          }


                        },
                        child: isAuthenticating
                            ? SizedBox(
                          width: 20.w,
                          height: 20.w,
                          child: const CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          ),
                        )
                            : Text(
                          'تسجيل الدخول',
                          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.fromLTRB(16.w, 0.h, 16.w, 20.h),
                      child: CustomOutlinedButton(
                        textColor: AppColors.mainColor,
                        text: "التسجيل كضيف",
                        onPressed: (){},
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                      ),
                    ),





                  ],
                ),
              ),
            ),
          );
        });
  }
}
