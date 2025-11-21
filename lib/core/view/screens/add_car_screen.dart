//
// import 'package:carzone/core/theme/app_colors.dart';
// import 'package:carzone/helpers/route_manger.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
//
// import '../../viewmodel/addcarvm/addcar_cubit.dart';
// import '../../viewmodel/addcarvm/addcar_state.dart';
// import '../../viewmodel/authvm/auth_state.dart';
// import '../../model/provinces.dart'; // 🚀 يجب التأكد من هذا المسار
// import '../components/choice_chip_group.dart';
// import '../components/custom_dropdown_field.dart';
// import '../components/custom_elevated_button.dart';
// import '../components/custom_outlined_button.dart';
// import '../components/custom_text_field.dart';
//
// import 'map_screen.dart'; // استيراد شاشة الخريطة
//
// import '../../viewmodel/authvm/auth_cubit.dart';
//
// // **********************************************
//
// class AddCarScreen extends StatefulWidget {
//   const AddCarScreen({super.key});
//
//   @override
//   State<AddCarScreen> createState() => _AddCarScreenState();
// }
//
// class _AddCarScreenState extends State<AddCarScreen> {
//   // للتحكم في حقول النصوص
//   final TextEditingController _titleController = TextEditingController();
//   final TextEditingController _brandController = TextEditingController();
//   final TextEditingController _modelController = TextEditingController();
//   final TextEditingController _detailsController = TextEditingController();
//   final TextEditingController _priceController = TextEditingController();
//
//   // لحالة الاختيارات
//   String? _selectedCity;
//   String? _selectedDistrict;
//   String? _selectedCurrency;
//   List<String> _selectedFuel = [];
//   List<String> _selectedCondition = [];
//   List<String> _selectedCylinders = [];
//
//   // 📍 الموقع المختار
//   double? _selectedLatitude;
//   double? _selectedLongitude;
//
//   // 🚀 القوائم الثابتة غير المحافظات
//   final List<String> _currencies = ['دولار', 'جنيه مصري', 'ريال سعودي'];
//   final List<String> _fuelOptions = ['بترول', 'غاز', 'ديزل', 'هايبرد'];
//   final List<String> _conditionOptions = ['جديدة', 'مستعملة', 'مصدومة'];
//   final List<String> _cylinderOptions = ['4', '6', '8', '+8'];
//
//
//   @override
//   void initState() {
//     super.initState();
//     // 🚀 استدعاء جلب المحافظات عند تهيئة الشاشة
//     context.read<AddCarCubit>().loadProvinces();
//   }
//
//   @override
//   void dispose() {
//     _titleController.dispose();
//     _brandController.dispose();
//     _modelController.dispose();
//     _detailsController.dispose();
//     _priceController.dispose();
//     super.dispose();
//   }
//
//   // 🚀 دالة مساعدة لإيجاد ProvinceModel بالاسم
//   ProvinceModel? _findProvinceByName(String name, List<ProvinceModel> allProvinces) {
//     return allProvinces.firstWhereOrNull((p) => p.name == name);
//   }
//
//   // 🚀 دالة للحصول على المديريات بناءً على المحافظة المختارة وقائمة البيانات الكاملة
//   List<String> _getDistrictsForCity(String? cityName, List<ProvinceModel> allProvinces) {
//     if (cityName == null || allProvinces.isEmpty) return [];
//
//     // 1. إيجاد ID المحافظة (التي parentId لها يساوي 0)
//     final selectedCity = allProvinces.firstWhereOrNull(
//           (p) => p.name == cityName && p.parentId == 0,
//     );
//
//     if (selectedCity == null) return [];
//
//     // 2. فلترة القائمة للحصول على المديريات التابعة لها
//     return allProvinces
//         .where((p) => p.parentId == selectedCity.id)
//         .map((p) => p.name)
//         .toList();
//   }
//
//   // ** التعديلات هنا: ربط حالة تسجيل الدخول بـ AuthCubit **
//   bool _isUserLoggedIn() {
//     final authState = context.read<AuthCubit>().state;
//     return authState is Authenticated;
//   }
//
//   // دالة عرض النافذة المنبثقة لطلب تسجيل الدخول
//   void _showAuthRequiredDialog() {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
//           title: Text(
//             'تسجيل الدخول مطلوب',
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),
//             textDirection: TextDirection.rtl,
//           ),
//           content: Text(
//             'لإضافة إعلان جديد، يجب عليك تسجيل الدخول أو إنشاء حساب أولاً.',
//             style: TextStyle(fontSize: 14.sp),
//             textDirection: TextDirection.rtl,
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.of(context).pop(),
//               child: Text(
//                 'إلغاء',
//                 style: TextStyle(color: Colors.grey, fontSize: 16.sp),
//               ),
//             ),
//             CustomElevatedButton(
//               text: 'تسجيل الدخول',
//               onPressed: () {
//                 Navigator.of(context).pop();
//
//                 Navigator.of(context).pushReplacementNamed('/login');// استخدام RouteManager
//               },
//               padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//               child: Text(
//                 'تسجيل الدخول',
//                 style: TextStyle(fontSize: 16.sp),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   // دالة لفتح شاشة اختيار الموقع على الخريطة
//   void _showMapScreen() async {
//     // 📍 الانتقال إلى شاشة الخريطة الحقيقية
//     final result = await Navigator.of(context).push(
//       MaterialPageRoute(
//         builder: (context) => const MapSelectionScreen(),
//       ),
//     );
//
//     // 📍 إذا تم إرجاع الإحداثيات من نوع LatLng
//     if (result != null && result is LatLng) {
//       setState(() {
//         _selectedLatitude = result.latitude;
//         _selectedLongitude = result.longitude;
//       });
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             'تم تحديد الموقع بنجاح.',
//             textDirection: TextDirection.rtl,
//           ),
//           duration: const Duration(seconds: 2),
//         ),
//       );
//     }
//   }
//
//
//   // 🚀 دالة النشر الفعلية باستخدام Cubit (تتطلب قائمة المحافظات)
//   void _publishAd(List<ProvinceModel> allProvinces) {
//     if (!_isUserLoggedIn()) {
//       _showAuthRequiredDialog();
//       return;
//     }
//
//     if (_titleController.text.isEmpty || _brandController.text.isEmpty || _priceController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('الرجاء تعبئة الحقول الأساسية المطلوبة.')),
//       );
//       return;
//     }
//
//     if (_selectedLatitude == null || _selectedLongitude == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('الرجاء تحديد موقع السيارة على الخريطة.')),
//       );
//     }
//
//     // 3. الحصول على IDs المحافظة والمديرية
//     final cityId = _findProvinceByName(_selectedCity ?? '', allProvinces)?.id;
//     final districtId = _findProvinceByName(_selectedDistrict ?? '', allProvinces)?.id;
//
//
//     // تجميع البيانات لإرسالها إلى API
//     final carData = {
//       'title': _titleController.text,
//       'brand': _brandController.text,
//       'model': _modelController.text,
//       'details': _detailsController.text,
//       'price': double.tryParse(_priceController.text) ?? 0.0,
//       'currency': _selectedCurrency,
//       // 🚀 إرسال IDs بدلاً من الأسماء
//       'city_id': cityId,
//       'district_id': districtId,
//
//       'fuel_type': _selectedFuel.isNotEmpty ? _selectedFuel.first : null,
//       'condition': _selectedCondition.isNotEmpty ? _selectedCondition.first : null,
//       'cylinders': _selectedCylinders.isNotEmpty ? int.tryParse(_selectedCylinders.first) : null,
//       'latitude': _selectedLatitude,
//       'longitude': _selectedLongitude,
//     };
//
//     // ⚠️ استدعاء دالة الإضافة في AddCarCubit (تم إزالة ApiProducts من المُعاملات)
//     context.read<AddCarCubit>().addCar(carData);
//   }
//
//   // مكونات مساعدة
//   Widget _buildSectionTitle(String title) {
//     return Padding(
//       padding: EdgeInsets.only(top: 20.h, bottom: 8.h),
//       child: Text(
//         title,
//         style: TextStyle(
//           fontSize: 18.sp,
//           fontWeight: FontWeight.bold,
//           color: Colors.black87,
//         ),
//         textDirection: TextDirection.rtl,
//       ),
//     );
//   }
//
//   // مكون لعرض حالة تحديد الموقع
//   Widget _buildLocationStatus() {
//     final bool isLocationSelected = _selectedLatitude != null && _selectedLongitude != null;
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
//       margin: EdgeInsets.only(top: 8.h),
//       decoration: BoxDecoration(
//         color: isLocationSelected ? Colors.green[50] : Colors.orange[50],
//         borderRadius: BorderRadius.circular(8.r),
//         border: Border.all(color: isLocationSelected ? Colors.green.shade300 : Colors.orange.shade300),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: [
//           Expanded(
//             child: Text(
//               isLocationSelected
//                   ? 'تم تحديد الموقع بنجاح (${_selectedLatitude!.toStringAsFixed(4)}, ${_selectedLongitude!.toStringAsFixed(4)})'
//                   : 'لم يتم تحديد موقع السيارة على الخريطة بعد.',
//               style: TextStyle(
//                 fontSize: 12.sp,
//                 color: isLocationSelected ? Colors.green[700] : Colors.orange[700],
//               ),
//               textDirection: TextDirection.rtl,
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//           SizedBox(width: 8.w),
//           Icon(
//             isLocationSelected ? Icons.check_circle : Icons.location_on_outlined,
//             color: isLocationSelected ? Colors.green : Colors.orange,
//             size: 18.sp,
//           ),
//         ],
//       ),
//     );
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.primary,
//       appBar: AppBar(
//         backgroundColor: AppColors.primary,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, size: 24.sp),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'أضف معلومات سيارتك',
//               style: TextStyle(
//                 fontSize: 25.sp,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             Text(
//               'وسيساعدك على إيجاد مشتري',
//               style: TextStyle(fontSize: 14.sp, color:AppColors.textColor),
//             ),
//           ],
//         ),
//       ),
//
//       // استخدام BlocConsumer للتعامل مع حالات الإضافة
//       body: BlocConsumer<AddCarCubit, AddCarState>(
//         listener: (context, state) {
//           if (state is AddCarSuccess) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text(state.successMessage)),
//             );
//             Navigator.of(context).pop();
//           } else if (state is AddCarError) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(content: Text(state.errorMessage)),
//             );
//           }
//         },
//         builder: (context, state) {
//           // 🚀 حالات التحميل والجاهزية
//           final bool isLoading = state is AddCarLoading;
//           final bool isLookupsLoading = state is AddCarLookupsLoading;
//           final bool isReady = state is AddCarReady || state is AddCarLoading;
//
//           final List<ProvinceModel> allProvinces = state.allProvinces;
//
//           // تصفية المحافظات الرئيسية للعرض
//           final List<String> cityNames = isReady
//               ? allProvinces.where((p) => p.parentId == 0).map((p) => p.name).toList()
//               : [];
//
//           // عرض مؤشر التحميل الرئيسي إذا لم تكن البيانات جاهزة
//           if (isLookupsLoading || (allProvinces.isEmpty && state is AddCarInitial)) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           return Column(
//             children: [
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: EdgeInsets.all(16.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       SizedBox(height: 20.h),
//                       // 1. العنوان
//                       _buildSectionTitle('العنوان'),
//                       CustomTextField(
//                         controller: _titleController,
//                         hintText: 'أول ما سيراه الزبون هو هذا العنوان',
//                         icon: null,
//                         enabled: !isLoading,
//                       ),
//
//                       // 2. الماركة
//                       _buildSectionTitle('الماركة'),
//                       CustomTextField(
//                         controller: _brandController,
//                         hintText: 'تأكد من كتابة الاسم صحيح لكي يسهل العثور عليها في البحث',
//                         icon: null,
//                         enabled: !isLoading,
//                       ),
//
//                       // 3. الموديل
//                       _buildSectionTitle('الموديل'),
//                       CustomTextField(
//                         controller: _modelController,
//                         hintText: 'تأكد من كتابة الاسم صحيح لكي يسهل العثور عليها في البحث',
//                         icon: null,
//                         enabled: !isLoading,
//                       ),
//
//                       // 4. المحافظة والموقع على الخريطة
//                       _buildSectionTitle('المحافظة'),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: CustomDropdownField(
//                               hintText: isLookupsLoading ? 'جاري التحميل...' : 'المحافظة',
//                               items: cityNames, // 🚀 القائمة الديناميكية
//                               selectedValue: _selectedCity,
//                               onChanged: isReady && !isLoading ? (value) {
//                                 setState(() {
//                                   _selectedCity = value;
//                                   _selectedDistrict = null;
//                                 });
//                               } : null,
//                             ),
//                           ),
//                           SizedBox(width: 10.w),
//                           Expanded(
//                             child: CustomDropdownField(
//                               hintText: 'المديرية',
//                               // 🚀 جلب المديريات التابعة للمحافظة المختارة
//                               items: _getDistrictsForCity(_selectedCity, allProvinces),
//                               selectedValue: _selectedDistrict,
//                               onChanged: isReady && !isLoading ? (value) => setState(() => _selectedDistrict = value) : null,
//                             ),
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 10.h),
//
//                       // 📍 زر تحديد الموقع على الخريطة
//                       CustomOutlinedButton(
//                         text: 'الموقع على الخريطة',
//                         textColor: AppColors.mainColor,
//                         onPressed: isLoading ? null : _showMapScreen,
//                         padding: EdgeInsets.symmetric(vertical: 14.h),
//                       ),
//
//                       // 📍 حالة تحديد الموقع
//                       _buildLocationStatus(),
//
//                       // 5. التفاصيل
//                       _buildSectionTitle('تفاصيل'),
//                       CustomTextField(
//                         controller: _detailsController,
//                         hintText: 'اكتب بعض التفاصيل عن السيارة',
//                         icon: null,
//                         enabled: !isLoading,
//                       ),
//
//                       // 6. السعر والعملة
//                       _buildSectionTitle('السعر'),
//                       Row(
//                         children: [
//                           Expanded(
//                             flex: 1,
//                             child: CustomDropdownField(
//                               hintText: 'العملة',
//                               items: _currencies,
//                               selectedValue: _selectedCurrency,
//                               onChanged: isLoading ? null : (value) => setState(() => _selectedCurrency = value),
//                             ),
//                           ),
//                           SizedBox(width: 10.w),
//                           Expanded(
//                             flex: 2,
//                             child: CustomTextField(
//                               controller: _priceController,
//                               hintText: 'أدخل سعر البيع',
//                               keyboardType: TextInputType.number,
//                               icon: null,
//                               enabled: !isLoading,
//                             ),
//                           ),
//                         ],
//                       ),
//
//                       // 7. نوع الوقود
//                       _buildSectionTitle('نوع الوقود'),
//                       ChoiceChipGroup(
//                         title: '',
//                         options: _fuelOptions,
//                         selectionType: SelectionType.single,
//                         initialSelection: _selectedFuel,
//                         onSelectionChanged: isLoading ? (selection) {} : (selection) => setState(() => _selectedFuel = selection),
//                         disabled: isLoading,
//                       ),
//
//                       // 8. الحالة
//                       _buildSectionTitle('الحالة'),
//                       ChoiceChipGroup(
//                         title: '',
//                         options: _conditionOptions,
//                         selectionType: SelectionType.single,
//                         initialSelection: _selectedCondition,
//                         onSelectionChanged: isLoading ? (selection) {} : (selection) => setState(() => _selectedCondition = selection),
//                         disabled: isLoading,
//                       ),
//
//                       // 9. عدد السلندرات
//                       _buildSectionTitle('عدد السلندرات'),
//                       ChoiceChipGroup(
//                         title: '',
//                         options: _cylinderOptions,
//                         selectionType: SelectionType.single,
//                         initialSelection: _selectedCylinders,
//                         onSelectionChanged: isLoading ? (selection) {} : (selection) => setState(() => _selectedCylinders = selection),
//                         disabled: isLoading,
//                       ),
//
//                       // 10. الصور
//                       _buildSectionTitle('صورة رئيسية'),
//                       Container(
//                         width: 100.w,
//                         height: 100.w,
//                         decoration: BoxDecoration(
//                           color: Colors.grey[200],
//                           borderRadius: BorderRadius.circular(10.r),
//                         ),
//                         child: IconButton(
//                           icon: Icon(Icons.add, size: 40.sp, color: Colors.grey[600]),
//                           onPressed: isLoading ? null : () {
//                             print('Add main image');
//                           },
//                         ),
//                       ),
//                       SizedBox(width: 10.w),
//                       Text(
//                         '* الصورة التي ستظهر في واجهة الإعلانات',
//                         style: TextStyle(fontSize: 12.sp, color: Colors.grey[500]),
//                         textDirection: TextDirection.rtl,
//                       ),
//
//                       SizedBox(height: 15.h),
//                       _buildSectionTitle('صور أخرى'),
//                       SizedBox(
//                         height: 80.w,
//                         child: ListView.separated(
//                           scrollDirection: Axis.horizontal,
//                           itemCount: 6,
//                           separatorBuilder: (context, index) => SizedBox(width: 10.w),
//                           itemBuilder: (context, index) {
//                             if (index == 5) { // زر الإضافة
//                               return Container(
//                                 width: 80.w,
//                                 height: 80.w,
//                                 decoration: BoxDecoration(
//                                   color: Colors.grey[200],
//                                   borderRadius: BorderRadius.circular(10.r),
//                                 ),
//                                 child: IconButton(
//                                   icon: Icon(Icons.add, size: 30.sp, color: Colors.grey[600]),
//                                   onPressed: isLoading ? null : () {
//                                     print('Add more images');
//                                   },
//                                 ),
//                               );
//                             }
//                             // صور فارغة (وهمية)
//                             return Container(
//                               width: 80.w,
//                               height: 80.w,
//                               decoration: BoxDecoration(
//                                 color: Colors.grey[200],
//                                 borderRadius: BorderRadius.circular(10.r),
//                               ),
//                               child: Center(
//                                 child: Icon(Icons.image_outlined, size: 30.sp, color: Colors.grey[400]),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                       SizedBox(height: 30.h),
//                     ],
//                   ),
//                 ),
//               ),
//               // زر النشر الثابت في الأسفل
//               Padding(
//                 padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 20.h),
//                 child: CustomElevatedButton(
//                   text: isLoading ? 'جاري النشر...' : 'نشر',
//                   // 🚀 تعطيل الزر إذا لم تكن البيانات جاهزة أو جاري التحميل
//                   onPressed: isReady && !isLoading ? () => _publishAd(allProvinces) : null,
//                   padding: EdgeInsets.symmetric(vertical: 16.h),
//                   child: isLoading
//                       ? const Center(child: CircularProgressIndicator(color: Colors.white))
//                       : Text('نشر', style: TextStyle(fontSize: 18.sp)),
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
//
// // ⚠️ دالة مساعدة مطلوبة: ضع هذه الدالة في ملف Extensions أو استخدم حزمة collection
// extension IterableX<T> on Iterable<T> {
//   T? firstWhereOrNull(bool Function(T element) test) {
//     for (var element in this) {
//       if (test(element)) return element;
//     }
//     return null;
//   }
// }
import 'package:carzone/core/theme/app_colors.dart';
import 'package:carzone/helpers/route_manger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../viewmodel/addcarvm/addcar_cubit.dart';
import '../../viewmodel/addcarvm/addcar_state.dart';
import '../../viewmodel/authvm/auth_state.dart';
import '../../model/provinces.dart';
import '../../model/brands.dart'; // 🚀 تم الاستيراد
import '../components/choice_chip_group.dart';
import '../components/custom_dropdown_field.dart';
import '../components/custom_elevated_button.dart';
import '../components/custom_outlined_button.dart';
import '../components/custom_text_field.dart';

import 'map_screen.dart'; // استيراد شاشة الخريطة

import '../../viewmodel/authvm/auth_cubit.dart';

// **********************************************

class AddCarScreen extends StatefulWidget {
  const AddCarScreen({super.key});

  @override
  State<AddCarScreen> createState() => _AddCarScreenState();
}

class _AddCarScreenState extends State<AddCarScreen> {
  // للتحكم في حقول النصوص
  final TextEditingController _titleController = TextEditingController();
  // ⚠️ تم تحويل هذا إلى حقل نصي لتخزين اسم الماركة، ولكن سيتم إرسال ID
  final TextEditingController _brandController = TextEditingController();
  final TextEditingController _modelController = TextEditingController();
  final TextEditingController _detailsController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  // لحالة الاختيارات
  String? _selectedCity;
  String? _selectedDistrict;
  String? _selectedCurrency;
  List<String> _selectedFuel = [];
  List<String> _selectedCondition = [];
  List<String> _selectedCylinders = [];

  // 📍 الموقع المختار
  double? _selectedLatitude;
  double? _selectedLongitude;

  // 🚀 متغير جديد لحمل ID الماركة
  int? _selectedBrandId;

  // 🚀 القوائم الثابتة (فقط العملات ستبقى محلية الآن)
  final List<String> _currencies = ['دولار', 'جنيه مصري', 'ريال سعودي'];


  @override
  void initState() {
    super.initState();
    // 🚀 استدعاء دالة جلب جميع البيانات الأساسية
    context.read<AddCarCubit>().loadLookups();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _brandController.dispose();
    _modelController.dispose();
    _detailsController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  // 🚀 دالة مساعدة لإيجاد ProvinceModel بالاسم
  ProvinceModel? _findProvinceByName(String name, List<ProvinceModel> allProvinces) {
    return allProvinces.firstWhereOrNull((p) => p.name == name);
  }

  // 🚀 دالة مساعدة لإيجاد BrandModel بالاسم
  BrandModel? _findBrandByName(String name, List<BrandModel> allBrands) {
    return allBrands.firstWhereOrNull((b) => b.name == name);
  }

  // 🚀 دالة للحصول على المديريات بناءً على المحافظة المختارة وقائمة البيانات الكاملة
  List<String> _getDistrictsForCity(String? cityName, List<ProvinceModel> allProvinces) {
    if (cityName == null || allProvinces.isEmpty) return [];

    // 1. إيجاد ID المحافظة (التي parentId لها يساوي 0)
    final selectedCity = allProvinces.firstWhereOrNull(
          (p) => p.name == cityName && p.parentId == 0,
    );

    if (selectedCity == null) return [];

    // 2. فلترة القائمة للحصول على المديريات التابعة لها
    return allProvinces
        .where((p) => p.parentId == selectedCity.id)
        .map((p) => p.name)
        .toList();
  }

  // ** التعديلات هنا: ربط حالة تسجيل الدخول بـ AuthCubit **
  bool _isUserLoggedIn() {
    final authState = context.read<AuthCubit>().state;
    return authState is Authenticated;
  }

  // دالة عرض النافذة المنبثقة لطلب تسجيل الدخول
  void _showAuthRequiredDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
          title: Text(
            'تسجيل الدخول مطلوب',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),
            textDirection: TextDirection.rtl,
          ),
          content: Text(
            'لإضافة إعلان جديد، يجب عليك تسجيل الدخول أو إنشاء حساب أولاً.',
            style: TextStyle(fontSize: 14.sp),
            textDirection: TextDirection.rtl,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'إلغاء',
                style: TextStyle(color: Colors.grey, fontSize: 16.sp),
              ),
            ),
            CustomElevatedButton(
              text: 'تسجيل الدخول',
              onPressed: () {
                Navigator.of(context).pop();

                Navigator.of(context).pushReplacementNamed('/login');// استخدام RouteManager
              },
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Text(
                'تسجيل الدخول',
                style: TextStyle(fontSize: 16.sp),
              ),
            ),
          ],
        );
      },
    );
  }

  // دالة لفتح شاشة اختيار الموقع على الخريطة
  void _showMapScreen() async {
    // 📍 الانتقال إلى شاشة الخريطة الحقيقية
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const MapSelectionScreen(),
      ),
    );

    // 📍 إذا تم إرجاع الإحداثيات من نوع LatLng
    if (result != null && result is LatLng) {
      setState(() {
        _selectedLatitude = result.latitude;
        _selectedLongitude = result.longitude;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'تم تحديد الموقع بنجاح.',
            textDirection: TextDirection.rtl,
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }


  // 🚀 دالة النشر الفعلية باستخدام Cubit (تتطلب قائمة المحافظات والماركات)
  void _publishAd(List<ProvinceModel> allProvinces, List<BrandModel> allBrands) {
    if (!_isUserLoggedIn()) {
      _showAuthRequiredDialog();
      return;
    }

    // 1. التحقق من الحقول الأساسية
    if (_titleController.text.isEmpty ||
        _selectedBrandId == null ||
        _priceController.text.isEmpty ||
        _selectedFuel.isEmpty ||
        _selectedCondition.isEmpty ||
        _selectedCylinders.isEmpty)
    {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء تعبئة جميع الحقول الأساسية المطلوبة.')),
      );
      return;
    }

    if (_selectedLatitude == null || _selectedLongitude == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء تحديد موقع السيارة على الخريطة.')),
        // duration: const Duration(seconds: 2),
      );
      return;
    }

    // 2. الحصول على IDs المحافظة والمديرية
    final cityModel = _findProvinceByName(_selectedCity ?? '', allProvinces);
    final districtModel = _findProvinceByName(_selectedDistrict ?? '', allProvinces);

    // ⚠️ إرسال ID الموقع النهائي: المديرية (إذا اختيرت) أو المحافظة
    final provinceToSendId = districtModel?.id ?? cityModel?.id;


    // 3. تجميع البيانات لإرسالها إلى API (مطابقة لـ ProductModel و cURL)
    final carData = {
      // البيانات الأساسية (مطابقة لأسماء الحقول في ProductModel والـ API)
      'title': _titleController.text,
      'description': _detailsController.text,
      'model_car': _modelController.text, // ⚠️ مطابقة اسم الحقل
      'price': _priceController.text, // ⚠️ إرسالها كنص لتطابق API

      // بيانات الـ Lookups والـ IDs
      'brand_id': _selectedBrandId, // 🚀 استخدام الـ ID
      'car_status': _selectedCondition.isNotEmpty ? _selectedCondition.first : null,
      'engine_number': _selectedCylinders.isNotEmpty ? _selectedCylinders.first : null,
      'fuel_type': _selectedFuel.isNotEmpty ? _selectedFuel.first : null,
      'province_id': provinceToSendId, // 🚀 إرسال ID الموقع النهائي

      // الموقع (الإحداثيات)
      'latitude': _selectedLatitude.toString(), // ⚠️ إرسالها كنص
      'longitude': _selectedLongitude.toString(), // ⚠️ إرسالها كنص

      // العملة (إذا كان API يستقبلها)
      'currency': _selectedCurrency,

      // ⚠️ ملاحظة: يجب إضافة حقول الصور هنا بعد معالجة رفع الملفات (File Upload)
    };

    // ⚠️ استدعاء دالة الإضافة في AddCarCubit
    context.read<AddCarCubit>().addCar(carData);
  }

  // مكونات مساعدة
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(top: 20.h, bottom: 8.h),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
        textDirection: TextDirection.rtl,
      ),
    );
  }

  // مكون لعرض حالة تحديد الموقع
  Widget _buildLocationStatus() {
    final bool isLocationSelected = _selectedLatitude != null && _selectedLongitude != null;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      margin: EdgeInsets.only(top: 8.h),
      decoration: BoxDecoration(
        color: isLocationSelected ? Colors.green[50] : Colors.orange[50],
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: isLocationSelected ? Colors.green.shade300 : Colors.orange.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Expanded(
            child: Text(
              isLocationSelected
                  ? 'تم تحديد الموقع بنجاح (${_selectedLatitude!.toStringAsFixed(4)}, ${_selectedLongitude!.toStringAsFixed(4)})'
                  : 'لم يتم تحديد موقع السيارة على الخريطة بعد.',
              style: TextStyle(
                fontSize: 12.sp,
                color: isLocationSelected ? Colors.green[700] : Colors.orange[700],
              ),
              textDirection: TextDirection.rtl,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(width: 8.w),
          Icon(
            isLocationSelected ? Icons.check_circle : Icons.location_on_outlined,
            color: isLocationSelected ? Colors.green : Colors.orange,
            size: 18.sp,
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 24.sp),
          onPressed: () => Navigator.of(context).pop(),
        ),

        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'أضف معلومات سيارتك',
              style: TextStyle(
                fontSize: 25.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'وسيساعدك على إيجاد مشتري',
              style: TextStyle(fontSize: 14.sp, color:AppColors.textColor),
            ),
          ],
        ),
      ),

      // استخدام BlocConsumer للتعامل مع حالات الإضافة
      body: BlocConsumer<AddCarCubit, AddCarState>(
        listener: (context, state) {
          if (state is AddCarSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.successMessage)),
            );
            Navigator.of(context).pop();
          } else if (state is AddCarError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage)),
            );
          }
        },
        builder: (context, state) {
          // 🚀 حالات التحميل والجاهزية
          final bool isLoading = state is AddCarLoading;
          final bool isLookupsLoading = state is AddCarLookupsLoading;
          final bool isReady = state is AddCarReady || state is AddCarLoading;

          final List<ProvinceModel> allProvinces = state.allProvinces;
          final List<BrandModel> allBrands = state.allBrands; // 🚀 جلب الماركات

          // 🚀 قوائم الاختيار الديناميكية
          final List<String> brandNames = allBrands.map((b) => b.name).toList();
          final List<String> fuelOptions = state.fuelTypes;
          final List<String> conditionOptions = state.carStatuses;
          final List<String> cylinderOptions = state.engineNumbers;

          // تصفية المحافظات الرئيسية للعرض
          final List<String> cityNames = isReady
              ? allProvinces.where((p) => p.parentId == 0).map((p) => p.name).toList()
              : [];

          // عرض مؤشر التحميل الرئيسي إذا لم تكن البيانات جاهزة
          if (isLookupsLoading || (allProvinces.isEmpty && allBrands.isEmpty && state is AddCarInitial)) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20.h),
                      // 1. العنوان
                      _buildSectionTitle('العنوان'),
                      CustomTextField(
                        controller: _titleController,
                        hintText: 'أول ما سيراه الزبون هو هذا العنوان',
                        icon: null,
                        enabled: !isLoading,
                      ),

                      // 2. الماركة (تم تحويله إلى قائمة منسدلة)
                      _buildSectionTitle('الماركة'),
                      CustomDropdownField(
                        hintText: isLookupsLoading ? 'جاري تحميل الماركات...' : 'ماركة السيارة',
                        items: brandNames, // 🚀 استخدام الماركات المجلوبة
                        // ⚠️ نستخدم نص المتحكم للعرض إذا كان موجودًا
                        selectedValue: _brandController.text.isNotEmpty ? _brandController.text : null,
                        onChanged: isReady && !isLoading ? (value) {
                          setState(() {
                            _brandController.text = value ?? '';
                            // 🚀 حفظ الـ ID
                            _selectedBrandId = _findBrandByName(value ?? '', allBrands)?.id;
                          });
                        } : null,
                      ),

                      // 3. الموديل
                      _buildSectionTitle('الموديل'),
                      CustomTextField(
                        controller: _modelController,
                        hintText: 'مثال: 2024 XLE',
                        icon: null,
                        enabled: !isLoading,
                      ),

                      // 4. المحافظة والموقع على الخريطة
                      _buildSectionTitle('المحافظة'),
                      Row(
                        children: [
                          Expanded(
                            child: CustomDropdownField(
                              hintText: isLookupsLoading ? 'جاري التحميل...' : 'المحافظة',
                              items: cityNames, // 🚀 القائمة الديناميكية
                              selectedValue: _selectedCity,
                              onChanged: isReady && !isLoading ? (value) {
                                setState(() {
                                  _selectedCity = value;
                                  _selectedDistrict = null;
                                });
                              } : null,
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: CustomDropdownField(
                              hintText: 'المديرية',
                              // 🚀 جلب المديريات التابعة للمحافظة المختارة
                              items: _getDistrictsForCity(_selectedCity, allProvinces),
                              selectedValue: _selectedDistrict,
                              onChanged: isReady && !isLoading ? (value) => setState(() => _selectedDistrict = value) : null,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),

                      // 📍 زر تحديد الموقع على الخريطة
                      CustomOutlinedButton(
                        text: 'الموقع على الخريطة',
                        textColor: AppColors.mainColor,
                        onPressed: isLoading ? null : _showMapScreen,
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                      ),

                      // 📍 حالة تحديد الموقع
                      _buildLocationStatus(),

                      // 5. التفاصيل
                      _buildSectionTitle('تفاصيل'),
                      CustomTextField(
                        controller: _detailsController,
                        hintText: 'اكتب بعض التفاصيل عن السيارة',
                        icon: null,
                        enabled: !isLoading,
                      ),

                      // 6. السعر والعملة
                      _buildSectionTitle('السعر'),
                      Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: CustomDropdownField(
                              hintText: 'العملة',
                              items: _currencies,
                              selectedValue: _selectedCurrency,
                              onChanged: isLoading ? null : (value) => setState(() => _selectedCurrency = value),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            flex: 2,
                            child: CustomTextField(
                              controller: _priceController,
                              hintText: 'أدخل سعر البيع',
                              keyboardType: TextInputType.number,
                              icon: null,
                              enabled: !isLoading,
                            ),
                          ),
                        ],
                      ),

                      // 7. نوع الوقود
                      _buildSectionTitle('نوع الوقود'),
                      ChoiceChipGroup(
                        title: '',
                        options: fuelOptions, // 🚀 استخدام البيانات المجلوبة من الكيوبت
                        selectionType: SelectionType.single,
                        initialSelection: _selectedFuel,
                        onSelectionChanged: isLoading ? (selection) {} : (selection) => setState(() => _selectedFuel = selection),
                        disabled: isLoading,
                      ),

                      // 8. الحالة
                      _buildSectionTitle('الحالة'),
                      ChoiceChipGroup(
                        title: '',
                        options: conditionOptions, // 🚀 استخدام البيانات المجلوبة من الكيوبت
                        selectionType: SelectionType.single,
                        initialSelection: _selectedCondition,
                        onSelectionChanged: isLoading ? (selection) {} : (selection) => setState(() => _selectedCondition = selection),
                        disabled: isLoading,
                      ),

                      // 9. عدد السلندرات
                      _buildSectionTitle('عدد السلندرات'),
                      ChoiceChipGroup(
                        title: '',
                        options: cylinderOptions, // 🚀 استخدام البيانات المجلوبة من الكيوبت
                        selectionType: SelectionType.single,
                        initialSelection: _selectedCylinders,
                        onSelectionChanged: isLoading ? (selection) {} : (selection) => setState(() => _selectedCylinders = selection),
                        disabled: isLoading,
                      ),

                      // 10. الصور
                      _buildSectionTitle('صورة رئيسية'),
                      Container(
                        width: 100.w,
                        height: 100.w,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: IconButton(
                          icon: Icon(Icons.add, size: 40.sp, color: Colors.grey[600]),
                          onPressed: isLoading ? null : () {
                            print('Add main image');
                          },
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        '* الصورة التي ستظهر في واجهة الإعلانات',
                        style: TextStyle(fontSize: 12.sp, color: Colors.grey[500]),
                        textDirection: TextDirection.rtl,
                      ),

                      SizedBox(height: 15.h),
                      _buildSectionTitle('صور أخرى'),
                      SizedBox(
                        height: 80.w,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: 6,
                          separatorBuilder: (context, index) => SizedBox(width: 10.w),
                          itemBuilder: (context, index) {
                            if (index == 5) { // زر الإضافة
                              return Container(
                                width: 80.w,
                                height: 80.w,
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: IconButton(
                                  icon: Icon(Icons.add, size: 30.sp, color: Colors.grey[600]),
                                  onPressed: isLoading ? null : () {
                                    print('Add more images');
                                  },
                                ),
                              );
                            }
                            // صور فارغة (وهمية)
                            return Container(
                              width: 80.w,
                              height: 80.w,
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Center(
                                child: Icon(Icons.image_outlined, size: 30.sp, color: Colors.grey[400]),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 30.h),
                    ],
                  ),
                ),
              ),
              // زر النشر الثابت في الأسفل
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 20.h),
                child: CustomElevatedButton(
                  text: isLoading ? 'جاري النشر...' : 'نشر',
                  // 🚀 تعطيل الزر إذا لم تكن البيانات جاهزة أو جاري التحميل
                  onPressed: isReady && !isLoading ? () => _publishAd(allProvinces, allBrands) : null,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: isLoading
                      ? const Center(child: CircularProgressIndicator(color: Colors.white))
                      : Text('نشر', style: TextStyle(fontSize: 18.sp)),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ⚠️ دالة مساعدة مطلوبة: ضع هذه الدالة في ملف Extensions أو استخدم حزمة collection
extension IterableX<T> on Iterable<T> {
  T? firstWhereOrNull(bool Function(T element) test) {
    for (var element in this) {
      if (test(element)) return element;
    }
    return null;
  }}