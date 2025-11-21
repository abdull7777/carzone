// import 'package:carzone/core/theme/app_colors.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../model/car_lookups_model.dart';
// import '../components/cars_grid_view.dart';
// import '../components/filter_bottom_sheet.dart';
// import '../components/search_filter_bar.dart';
//  // استيراد المكون الجديد
//
// class ProductsListScreen extends StatefulWidget {
//   final String title;
//   final List<Car> initialCars;
//
//   const ProductsListScreen({
//     super.key,
//     required this.title,
//     required this.initialCars,
//   });
//
//   @override
//   State<ProductsListScreen> createState() => _ProductsListScreenState();
// }
//
// class _ProductsListScreenState extends State<ProductsListScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   Map<String, dynamic> _currentFilters = {};
//
//   List<Car> _displayedCars = [];
//
//   @override
//   void initState() {
//     super.initState();
//     _displayedCars = widget.initialCars;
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
//       List<Car> tempCars = widget.initialCars;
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
//       _displayedCars = tempCars;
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
//         backgroundColor: Colors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, color: Colors.grey[700], size: 24.sp),
//           onPressed: () {
//             Navigator.of(context).pop();
//           },
//         ),
//         title: Text(
//           widget.title,
//           style: TextStyle(
//             fontSize: 20.sp,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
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
//               cars: _displayedCars,
//               emptyMessage: 'لا توجد سيارات مطابقة لمعايير البحث أو الفلترة.',
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }