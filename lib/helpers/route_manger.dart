
import 'package:carzone/core/view/screens/add_car_screen.dart';
import 'package:carzone/core/view/screens/home_screen.dart';
import 'package:carzone/core/view/screens/login_screen.dart';
import 'package:carzone/core/view/screens/profile_screen.dart';
import 'package:carzone/core/view/screens/register_screen.dart';
import 'package:carzone/core/view/screens/splash_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';



class RouteManager{
  static Route? generatRoutes(RouteSettings settings){

    switch(settings.name){
      case '/home':return MaterialPageRoute(builder: (ctx)=>HomeScreen());
      case '/splash':return MaterialPageRoute(builder: (ctx)=>SplashScreen());
      case '/login':return MaterialPageRoute(builder: (ctx)=>LoginScreen());
      case '/register':return MaterialPageRoute(builder: (ctx)=>RegisterScreen());
      case '/profile':return MaterialPageRoute(builder: (ctx)=>ProfileScreen());
      case '/addcar':return MaterialPageRoute(builder: (ctx)=>AddCarScreen());
      default:return MaterialPageRoute(builder: (ctx)=>Scaffold());
    }
  }

}