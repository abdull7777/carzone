// import 'package:carzone/core/theme/app_colors.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../model/car.dart';
// import '../components/cars_grid_view.dart';
// import '../components/filter_bottom_sheet.dart';
// import '../components/search_filter_bar.dart';
//
//
// class SearchScreen extends StatefulWidget {
//   const SearchScreen({super.key});
//
//   @override
//   State<SearchScreen> createState() => _SearchScreenState();
// }
//
// class _SearchScreenState extends State<SearchScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   Map<String, dynamic> _currentFilters = {};
//
//   final List<Car> _allCars = [
//     // نفس بيانات السيارات الوهمية
//     Car(imageUrl: 'https://cdn.bmw.tech/car/M4.jpg', title: 'سيارة بي ام دبليو جديد', price: '10,000 دولار', location: 'المنصورة', car_status: 'جديد', statusColor: Colors.green[600]),
//     Car(imageUrl: 'https://cdn.bmw.tech/car/M4-front.jpg', title: 'سيارة مرسيدس C-Class', price: '15,000 دولار', location: 'القاهرة', car_status: 'مستعملة', statusColor: Colors.orange[600]),
//     Car(imageUrl: 'https://cdn.bmw.tech/car/M4-side.jpg', title: 'تويوتا كامري 2023', price: '12,000 دولار', location: 'الإسكندرية', car_status: 'جديد', statusColor: Colors.green[600]),
//     Car(imageUrl: 'https://cdn.bmw.tech/car/M4.jpg', title: 'هوندا سيفيك', price: '8,000 دولار', location: 'الجيزة', car_status: 'مخفضة', statusColor: Colors.red[600]),
//     Car(imageUrl: 'https://cdn.bmw.tech/car/M4-front.jpg', title: 'فورد موستانج', price: '20,000 دولار', location: 'طنطا', car_status: 'جديد', statusColor: Colors.green[600]),
//   ];
//
//   List<Car> _filteredCars = [];
//
//   @override
//   void initState() {
//     super.initState();
//     _filteredCars = _allCars;
//   }
//
//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }
//
//   void _applySearchAndFilters() {
//     setState(() {
//       List<Car> tempCars = _allCars;
//
//       // تطبيق البحث النصي
//       if (_searchController.text.isNotEmpty) {
//         final queryLower = _searchController.text.toLowerCase();
//         tempCars = tempCars.where((car) {
//           final titleLower = car.title!.toLowerCase();
//           return titleLower.contains(queryLower);
//         }).toList();
//       }
//
//       // تطبيق الفلاتر
//       final brands = _currentFilters['brands'] as List<String>?;
//       if (brands != null && brands.isNotEmpty) {
//         tempCars = tempCars.where((car) {
//           return brands.any((brand) => car.title!.toLowerCase().contains(brand.toLowerCase()));
//         }).toList();
//       }
//
//       final models = _currentFilters['models'] as List<String>?;
//       if (models != null && models.isNotEmpty) {
//         tempCars = tempCars.where((car) {
//           return models.any((model) => car.title!.toLowerCase().contains(model.toLowerCase()));
//         }).toList();
//       }
//
//       final fuelType = _currentFilters['fuelType'] as String?;
//       if (fuelType != null) {
//         // ستحتاج لخاصية `fuelType` في نموذج `Car`
//         return;
//       }
//
//       final double? minPrice = _currentFilters['minPrice'];
//       final double? maxPrice = _currentFilters['maxPrice'];
//       if (minPrice != null || maxPrice != null) {
//         tempCars = tempCars.where((car) {
//           final carPriceText = car.price!.replaceAll(RegExp(r'[^0-9.]'), '');
//           final carPrice = double.tryParse(carPriceText);
//           if (carPrice == null) return false;
//           bool passesMin = minPrice == null || carPrice >= minPrice;
//           bool passesMax = maxPrice == null || carPrice <= maxPrice;
//           return passesMin && passesMax;
//         }).toList();
//       }
//
//       final city = _currentFilters['city'] as String?;
//       if (city != null) {
//         tempCars = tempCars.where((car) {
//           return car.location!.toLowerCase() == city.toLowerCase();
//         }).toList();
//       }
//
//       _filteredCars = tempCars;
//     });
//   }
//
//   void _showFilterBottomSheet() {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       builder: (context) {
//         return FilterBottomSheet(
//           onApplyFilters: (filters) {
//             setState(() {
//               _currentFilters = filters;
//             });
//             _applySearchAndFilters();
//           },
//           initialFilters: _currentFilters,
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.primary,
//       appBar: AppBar(
//         backgroundColor: AppColors.primary,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back,  size: 24.sp),
//           onPressed: () {
//             // Navigator.of(context).pop();
//           },
//         ),
//       ),
//       body: Column(
//         children: [
//           // استخدام مكون شريط البحث والفلترة
//           SearchFilterBar(
//             searchController: _searchController,
//             onSearchSubmitted: (ctx){
//               _applySearchAndFilters();
//             },
//             onFilterPressed: _showFilterBottomSheet,
//             onSearchChanged: (query) {
//               // يمكن تطبيق البحث مباشرة أثناء الكتابة
//               // _applySearchAndFilters();
//             },
//           ),
//           Expanded(
//             // استخدام مكون عرض الشبكة للسيارات
//             child: CarsGridView(
//               cars: _filteredCars,
//               emptyMessage: 'لا توجد سيارات مطابقة لمعايير البحث أو الفلترة.',
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }