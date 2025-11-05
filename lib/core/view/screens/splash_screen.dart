import 'package:carzone/core/viewmodel/authvm/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../theme/app_assets.dart';
import '../../theme/app_colors.dart';
import 'login_screen.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override

  Widget build(BuildContext context) {
    checkAuthAndNavigate(context);
    return Scaffold(
     backgroundColor: AppColors.primary,
      body: Center(
        child: Image.asset(AppAssets.car),
      ),
    );
  }
}
checkAuthAndNavigate(BuildContext ctx) {
  Future.delayed(Duration(seconds: 3), () {
    AuthCubit usersVM = AuthCubit();
    if (usersVM.isLogged())
      Navigator.pushReplacementNamed(ctx, '/home');
    else
      Navigator.pushReplacementNamed(ctx, '/login');
  });
}
