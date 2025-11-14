
import 'package:carzone/core/theme/app_colors.dart';
import 'package:carzone/core/view/components/custom_outlined_button.dart';
import 'package:carzone/core/view/components/google_login.dart';
import 'package:carzone/core/view/components/textapp.dart';
import 'package:carzone/core/viewmodel/authvm/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../../helpers/api_response_manager.dart';
import '../../enums/status_enum.dart';
import '../../viewmodel/authvm/auth_state.dart';
import '../components/custom_button.dart';
import '../components/custom_elevated_button.dart';
import '../components/custom_text_field.dart';
import '../components/password_text_field.dart';
class LoginScreen extends StatelessWidget {
   LoginScreen({super.key});
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();



  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
    return BlocConsumer<AuthCubit,AuthState>(
      listener: (context, state) {
        if (state is Authenticated) {
          // التنقل إلى الشاشة الرئيسية (Home Screen)
          // يفضل استخدام أسماء المسارات من RouteNames إذا كانت مُعرّفة
          Navigator.of(context).pushReplacementNamed('/profile');
        }

        // يمكن إضافة منطق آخر هنا، مثل:
        // if (state is AuthError) { عرض رسالة خطأ معينة }
        else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Login Failed: ${state.message}')),
          );
        }
      },
      builder: (context,state){
        final isAuthenticating = state is Authenticating;



        return  Scaffold(
          backgroundColor: AppColors.primary,
          body: Form(
            key:_formKey ,
            child: SingleChildScrollView(
                padding: EdgeInsets.all(16.w),
              child: Column(

                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 20.h,
                // mainAxisAlignment: MainAxisAlignment.center,
                // crossAxisAlignment: CrossAxisAlignment.end,
                children: [

                  TextApp(title: "مرحبا بعودتك",
                    subtitle2: "انشاء حساب",
                    subtitle: " ليس لديك حساب ؟",

                  ),

                  GoogleLogin(

                    // onPressed: () {
                    //   // context.read<AuthCubit>().loginByGoogle();
                    // },
                    onPressed: isAuthenticating ? null : (){
                      authCubit.loginByGoogle();
                      // await  AppFirebaseAuth().loginByGmail();
                    },


                  ),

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

                  CustomTextField(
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
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        print('Forgot Password');
                      },
                      child: Text(
                        'هل نسيت كلمة السر؟',
                        style: TextStyle(color:AppColors.textColor, fontSize: 12.sp),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 20.h),
                    child: CustomElevatedButton(

                      // text: isAuthenticating ? 'جاري الدخول...' : 'تسجيل الدخول',
                      onPressed: isAuthenticating ? null : () async {
                        if (_formKey.currentState!.validate()) {

                          ApiResponseManager result = await authCubit.login(
                            email: _emailController.text.trim(),
                            password: _passwordController.text.trim(),
                          );

                          // عرض رسائل الخطأ التي لم تعالجها حالة BlocConsumer
                          if (result.status != ResponseStatus.success) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(result.errorMessage ?? 'فشل غير متوقع في تسجيل الدخول.'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        }
                      },
                      padding: EdgeInsets.symmetric(vertical: 16.h),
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
                        style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: Colors.white),
                      ),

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
      },
    );
  }
}
