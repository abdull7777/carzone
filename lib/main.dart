
import 'package:carzone/core/view/screens/add_car_screen.dart';
import 'package:carzone/core/viewmodel/addcarvm/addcar_cubit.dart';
import 'package:carzone/core/viewmodel/productsvm/products_cubit.dart';
import 'package:carzone/core/viewmodel/profilvm/profile_cubit.dart';
import 'package:carzone/helpers/notifications_manager.dart';
// import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'core/repositories/products_repo/api_products.dart';
import 'core/repositories/profile_repo/profilerepository.dart';
import 'core/view/screens/map_screen.dart';
import 'core/viewmodel/authvm/auth_cubit.dart';
import 'firebase_options.dart';
import 'helpers/route_manger.dart';

// Future<void>handleMessages(RemoteMessage message)async{
//
//
// }
void main()async{
  await GetStorage.init();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // FirebaseMessaging.onBackgroundMessage(handleMessages);
  // NotificationsManager.getInstance.setupFirebaseMessaging();
  // await EasyLocalization.ensureInitialized();
  runApp( MyApp(),
      // EasyLocalization(child: MyApp(),
      // // supportedLocales: [Locale('en'),Locale('er')],
      // // path:"assets/translations",
      // // fallbackLocale: Locale('er'),
  // )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
            providers: [
              BlocProvider(create: (ctx)=>AuthCubit()),
              BlocProvider(create: (ctx)=>ProductsCubit(ApiProducts())),
              BlocProvider(create: (ctx)=>AddCarCubit(ApiProducts())),
              BlocProvider(create: (ctx)=>ProfileCubit(ProfileRepositoryImpl())),
            ],
            child:MaterialApp(
                debugShowCheckedModeBanner: false,
                // localizationsDelegates: context.localizationDelegates,
                // supportedLocales: context.supportedLocales,
                // locale:  context.locale,
                initialRoute: '/splash',
                onGenerateRoute: RouteManager.generatRoutes,
                // home:AddCarScreen()
              // ProductsListScreen(title: 'سيارات قريبة منك',
              //   initialCars: [
              //     // بيانات سيارات وهمية لتجربة الشاشة
              //     Car(imageUrl: 'https://cdn.bmw.tech/car/M4.jpg', title: 'بي ام دبليو M3', price: '10,000 دولار', location: 'المنصورة', status: 'جديد', statusColor: Colors.green[600]),
              //     Car(imageUrl: 'https://cdn.bmw.tech/car/M4-front.jpg', title: 'مرسيدس C200', price: '15,000 دولار', location: 'القاهرة', status: 'مستعملة', statusColor: Colors.orange[600]),
              //     Car(imageUrl: 'https://cdn.bmw.tech/car/M4-side.jpg', title: 'تويوتا كامري', price: '12,000 دولار', location: 'المنصورة', status: 'جديد', statusColor: Colors.green[600]),
              //     Car(imageUrl: 'https://cdn.bmw.tech/car/M4.jpg', title: 'هوندا سيفيك', price: '8,000 دولار', location: 'الإسكندرية', status: 'مخفضة', statusColor: Colors.red[600]),
              //     Car(imageUrl: 'https://cdn.bmw.tech/car/M4-front.jpg', title: 'فورد موستانج', price: '20,000 دولار', location: 'القاهرة', status: 'جديد', statusColor: Colors.green[600]),
              //     Car(imageUrl: 'https://cdn.bmw.tech/car/M4-side.jpg', title: 'كيا سيراتو', price: '9,500 دولار', location: 'المنصورة', status: 'جديد', statusColor: Colors.green[600]),
              //   ],
              // ),
            ) );
      },
    );
  }
}