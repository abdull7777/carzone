// // lib/screens/profile_screen.dart
// import 'package:carzone/core/theme/app_colors.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart'; // <--- تأكد من هذا الاستيراد
//
// import '../../model/car.dart';
// import '../../model/users.dart';
// import '../../theme/app_assets.dart';
// import '../components/custom_elevated_button.dart';
// import '../components/custom_text_field.dart';
// import '../components/ex.dart'; // CarCardddd
//
//
//
//
// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({Key? key}) : super(key: key);
//
//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }
//
// class _ProfileScreenState extends State<ProfileScreen> {
//   UserProfile _userProfile = UserProfile(
//     name: 'محمد علي',
//     email: 'mohamed.ali@example.com',
//     phone: '0501234567',
//   );
//
//   // List<Car> _addedCars = [
//   //   Car(imageUrl: AppAssets.car, title: 'سيارة بي ام دبليو جديد', price: '10,000 دولار', car_status: 'جديد', statusColor: Colors.green[600], location: '',id: '1'),
//   //   Car(imageUrl: AppAssets.car, title: 'سيارة مرسيدس C-Class', price: '15,000 دولار', car_status: 'مستعملة', statusColor: Colors.orange[600], location: '',id: '2'),
//   //
//   // ];
//
//   bool _isEditingProfile = false;
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     _nameController.text = _userProfile.name;
//     _emailController.text = _userProfile.email;
//     _phoneController.text = _userProfile.phone;
//   }
//
//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     super.dispose();
//   }
//
//   void _toggleEditProfile() {
//     setState(() {
//       _isEditingProfile = !_isEditingProfile;
//       if (!_isEditingProfile) {
//         // If exiting edit mode without saving, revert changes
//         _nameController.text = _userProfile.name;
//         _emailController.text = _userProfile.email;
//         _phoneController.text = _userProfile.phone;
//       }
//     });
//   }
//
//   void _saveProfileChanges() {
//     setState(() {
//       _userProfile = _userProfile.copyWith(
//         name: _nameController.text,
//         email: _emailController.text,
//         phone: _phoneController.text,
//       );
//       _isEditingProfile = false;
//     });
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('تم حفظ البيانات الشخصية.')),
//     );
//   }
//
//   Future<void> _showChangePasswordDialog() async {
//     await showDialog(
//       context: context,
//       builder: (context) => const ChangePasswordDialog(),
//     );
//   }
//
//   Future<void> _showDeleteCarConfirmation(Car car) async {
//     final bool? confirmed = await showDialog<bool>(
//       context: context,
//       builder: (context) => ConfirmationDialog(
//         title: 'حذف سيارة',
//         message: 'هل أنت متأكد من حذف سيارة ${car.title}؟',
//         confirmButtonText: 'حذف',
//         onConfirm: () {
//           // Logic to delete the car
//           setState(() {
//             _addedCars.removeWhere((c) => c.id == car.id);
//           });
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('تم حذف سيارة ${car.title}.')),
//           );
//         },
//       ),
//     );
//     print('Delete confirmed: $confirmed');
//   }
//
//   Future<void> _showEditCarDialog(Car car) async {
//     // In a real app, this would open a dialog or new screen to edit car details
//     final bool? confirmed = await showDialog<bool>(
//       context: context,
//       builder: (context) => ConfirmationDialog(
//         title: 'تعديل سيارة',
//         message: 'هل أنت متأكد من تعديل سيارة ${car.title}؟\n(هنا سيظهر نموذج تعديل السيارة)',
//         confirmButtonText: 'تعديل',
//         confirmButtonColor: Colors.blue,
//         onConfirm: () {
//           // Simulate saving changes for the car
//           setState(() {
//             // Find car and update its properties
//             final index = _addedCars.indexWhere((c) => c.id == car.id);
//             if (index != -1) {
//               _addedCars[index] = car.copyWith(title: '${car.title} (معدلة)'); // Example update
//             }
//           });
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('تم تعديل سيارة ${car.title}.')),
//           );
//         },
//       ),
//     );
//     print('Edit confirmed: $confirmed');
//   }
//
//   void _addNewCar() {
//     // In a real app, this would open a dialog or new screen to add a new car
//     setState(() {
//       _addedCars.add(
//         Car(
//           id: DateTime.now().millisecondsSinceEpoch.toString(),
//           title: 'سيارة جديدة',
//           price: 'N/A',
//           imageUrl:
//           'https://via.placeholder.com/150/CCCCCC/FFFFFF?text=New+Car',
//           location: 'صنعاء', car_status: 'حديد', // Placeholder image
//         ),
//       );
//     });
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('تمت إضافة سيارة جديدة بنجاح.')),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//       // حجم الخط مناسب للشاشة الأكبر
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back, size: 28.sp), // حجم الأيقونة أكبر
//           onPressed: () {
//             // Navigator.pop(context); // Implement actual back navigation
//           },
//         ),
//         actions: [
//           IconButton(
//             icon: Icon(_isEditingProfile ? Icons.close : Icons.edit, size: 28.sp), // حجم الأيقونة أكبر
//             onPressed: _toggleEditProfile,
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16.0.w), // استخدام .w
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Profile Picture
//             Center(
//               child: Stack(
//                 children: [
//                   Container(
//                     height: 124.h,
//                     width:112.w ,
//             decoration: BoxDecoration(
//               // borderRadius: BorderRadius.circular(70.r),
//               shape: BoxShape.circle,
//               border: Border.all(width: 1.w,color: AppColors.mainColor)
//             ),
//
//                       child: Icon(Icons.person_2_outlined,color: Colors.black, size: 48.sp)),
//                   Positioned(
//                     bottom: 0,
//                     right: 0,
//                     child: GestureDetector(
//                       onTap: () {
//                         // TODO: Implement change profile picture logic
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(content: Text('تغيير صورة الملف الشخصي')),
//                         );
//                       },
//                       child: CircleAvatar(
//                         radius: 25.r, // تكبير نصف القطر
//                         backgroundColor: AppColors.iconColor,
//                         child: Icon(Icons.edit, size: 25.sp,color: Colors.black,), // تكبير حجم الأيقونة
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 32.h), // استخدام .h
//
//             // Personal Info Section
//             Text(
//               'البيانات الشخصية',
//               style: TextStyle(fontSize: 36.sp, fontWeight: FontWeight.bold), // استخدام .sp
//             ),
//             // Divider(thickness: 1.h, height: 24.h), // استخدام .h
//             SizedBox(height: 16.h),
//             CustomTextField(
//               hintText: 'الاسم',
//               controller: _nameController,
//               readOnly: !_isEditingProfile,
//               // onChanged: _isEditingProfile ? (value) {} : null,
//             ),
//             SizedBox(height: 16.h),
//             CustomTextField(
//               hintText: 'البريد',
//               controller: _emailController,
//               readOnly: !_isEditingProfile,
//               keyboardType: TextInputType.emailAddress,
//               // onChanged: _isEditingProfile ? (value) {} : null,
//             ),
//             SizedBox(height: 16.h),
//             CustomTextField(
//               hintText: 'الهاتف',
//               controller: _phoneController,
//               readOnly: !_isEditingProfile,
//               keyboardType: TextInputType.phone,
//               // onChanged: _isEditingProfile ? (value) {} : null,
//             ),
//             SizedBox(height: 16.h), // استخدام .h
//             CustomElevatedButton(
//               text: 'تغيير كلمة السر',
//               onPressed: _showChangePasswordDialog,
//               backgroundColor: AppColors.mainColor,
//               textColor: AppColors.primary,
//               // height: 50.h, // يمكنك إضافة ارتفاع مخصص للزر داخل الـ CustomElevatedButton
//               // fontSize: 18.sp, // أو حجم الخط
//             ),
//             SizedBox(height: 20.h), // استخدام .h
//             CustomElevatedButton(
//               text: 'حفظ',
//               onPressed: _isEditingProfile ? _saveProfileChanges : null,
//               backgroundColor: _isEditingProfile ? AppColors.mainColor : AppColors.iconColor,
//               // height: 50.h,
//               // fontSize: 18.sp,
//             ),
//             SizedBox(height: 36.h), // استخدام .h
//
//             // Added Cars Section
//             Text(
//               'السيارات المضافة',
//               style: TextStyle(fontSize: 36.sp, fontWeight: FontWeight.bold), // استخدام .sp
//             ),
//             // Divider(thickness: 1.h, height: 24.h), // استخدام .h
//             _addedCars.isEmpty
//                 ? Center(
//               child: Padding(
//                 padding: EdgeInsets.all(32.0.w), // استخدام .w
//                 child: Text('لم يتم إضافة سيارات بعد.', style: TextStyle(fontSize: 16.sp)), // استخدام .sp
//               ),
//             )
//                 : ListView.builder(
//               shrinkWrap: true,
//               physics:  NeverScrollableScrollPhysics(),
//               itemCount: _addedCars.length,
//               itemBuilder: (context, index) {
//                 final car = _addedCars[index];
//                 return CarCardddd(
//                   carName: car.title!,
//                   carPrice: car.price!,
//                   imageUrl: car.imageUrl!,
//                   onEdit: () => _showEditCarDialog(car),
//                   onDelete: () => _showDeleteCarConfirmation(car), carState: car.car_status!,
//                   // هنا ستحتاج للتأكد من أن CarCardddd نفسها تستخدم ScreenUtil بشكل صحيح
//                   // إذا لم تكن كذلك، فستحتاج لتعديلها أيضًا.
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//
//     );
//   }
// }