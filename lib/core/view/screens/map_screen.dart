// // /*
// //
// //
// // import 'dart:async';
// //
// // import 'package:flutter/material.dart';
// // import 'package:geolocator/geolocator.dart';
// // import 'package:google_maps_flutter/google_maps_flutter.dart';
// // import 'package:permission_handler/permission_handler.dart';
// // class MapScreen extends StatefulWidget {
// //   const MapScreen ({super.key});
// //
// //   @override
// //   State<MapScreen> createState() => _MapScreenState();
// // }
// //
// // class _MapScreenState extends State<MapScreen> {
// //  Completer<GoogleMapController>mapController=Completer();
// //  Set<Marker>mapMarkers={};
// //   CameraPosition defultlocation=CameraPosition(
// //     zoom: 18,
// //       target: LatLng(15.2873644, 44.2281298));
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: Stack(
// //         children: [
// //           GoogleMap(
// //             onMapCreated: (controller){
// //               mapController.complete(controller);
// //             },
// //             markers:mapMarkers,
// //             mapType: MapType.normal,
// //               initialCameraPosition: defultlocation),
// //           InkWell(
// //             onTap: (){
// //               getLocation();
// //             },
// //             child: Container(
// //               width: 80,
// //               height: 50,
// //
// //             ),
// //           )
// //         ],
// //       ) ,
// //     );
// //
// //
// //
// //   }
// //
// //
// //
// //
// //
// //   getLocation(){
// //   checkLocationPermission();
// //   }
// //
// //   checkLocationPermission()async{
// //    PermissionStatus locationStatus=await Permission.location.request();
// //    if(locationStatus.isGranted){
// //      Position myLocation=await Geolocator.getCurrentPosition();
// //      LatLng myLocationLatLng=  LatLng(myLocation.latitude,myLocation.longitude);
// //      mapController.future.then((x){
// //        x.animateCamera(CameraUpdate.newCameraPosition(
// //            CameraPosition(target:myLocationLatLng ,zoom: 16),
// //        ),
// //        );
// //        Marker myLocationMarker=Marker(markerId: MarkerId('myLocation'),position:myLocationLatLng );
// //        mapMarkers.add(myLocationMarker);
// //        setState(() {
// //
// //        });
// //      });
// //    }
// //   }
// //
// // }
// // */
//
import 'package:carzone/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

// استيراد مكون الزر المخصص (تأكد من صحة المسار)
import '../components/custom_elevated_button.dart';

// 📍 شاشة اختيار الموقع الحقيقية
class MapSelectionScreen extends StatefulWidget {
  const MapSelectionScreen({super.key});

  @override
  State<MapSelectionScreen> createState() => _MapSelectionScreenState();
}

class _MapSelectionScreenState extends State<MapSelectionScreen> {
  GoogleMapController? _mapController;

  // إحداثيات افتراضية لمركز اليمن (صنعاء)
  static const LatLng _initialPosition = LatLng(15.3694, 44.1910);

  // الموقع الذي اختاره المستخدم بالنقر
  LatLng? _selectedLocation;

  // مجموعة العلامات (Markers) التي ستظهر على الخريطة
  final Set<Marker> _markers = {};

  bool _isLoadingLocation = false;

  @override
  void initState() {
    super.initState();
    // عند بدء التشغيل، يتم تحديد الموقع الافتراضي (مركز الخريطة)
    _selectedLocation = _initialPosition;
    _addMarker(_initialPosition);
  }

  // دالة لإضافة علامة (Marker) عند النقر أو تحديد الموقع
  void _addMarker(LatLng position) {
    setState(() {
      _selectedLocation = position;
      _markers.clear();
      _markers.add(
        Marker(
          markerId: const MarkerId('selectedLocation'),
          position: position,
          infoWindow: const InfoWindow(
            title: 'الموقع المختار',
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      );
    });
  }

  // دالة للانتقال بالكاميرا إلى موقع محدد
  void _animateToPosition(LatLng position) {
    _mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: position,
          zoom: 14.0, // تكبير مناسب
        ),
      ),
    );
  }

  // دالة جلب الموقع الحالي (GPS)
  Future<void> _getCurrentLocation() async {
    setState(() {
      _isLoadingLocation = true;
    });

    try {
      Position position = await _determinePosition();
      final currentLatLng = LatLng(position.latitude, position.longitude);

      // تحديث العلامة (Marker) والموقع المختار
      _addMarker(currentLatLng);
      // تحريك الكاميرا إلى الموقع الحالي
      _animateToPosition(currentLatLng);

    } catch (e) {
      // عرض خطأ في حالة فشل جلب الموقع
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('فشل تحديد الموقع: ${e.toString()}', textDirection: TextDirection.rtl)),
      );
    } finally {
      setState(() {
        _isLoadingLocation = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اختر موقع السيارة'),
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // 🗺️ الخريطة الحقيقية
          GoogleMap(
            mapType: MapType.normal,
            initialCameraPosition: const CameraPosition(
              target: _initialPosition, // البدء من مركز اليمن
              zoom: 7.0, // تكبير لرؤية اليمن
            ),
            onMapCreated: (GoogleMapController controller) {
              _mapController = controller;
            },
            onTap: (LatLng position) {
              // السماح للمستخدم بالنقر على الخريطة لاختيار موقع
              _addMarker(position);
            },
            markers: _markers,
            myLocationEnabled: true, // إظهار نقطة الموقع الحالي (الزرقاء)
            myLocationButtonEnabled: false, // سنستخدم زرنا المخصص
          ),

          // أزرار التحكم (تحديد الموقع وتأكيد)
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.all(20.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // زر تحديد الموقع الحالي (GPS)
                  CustomElevatedButton(
                    text: _isLoadingLocation ? 'جاري تحديد الموقع...' : 'تحديد موقعي الحالي',
                    onPressed: _isLoadingLocation ? null : _getCurrentLocation,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: _isLoadingLocation
                        ? const Center(child: CircularProgressIndicator(color: Colors.white))
                        : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.my_location, size: 24.sp),
                        SizedBox(width: 8.w),
                        Text('تحديد موقعي الحالي', style: TextStyle(fontSize: 18.sp)),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),
                  // زر تأكيد الاختيار
                  CustomElevatedButton(
                    text: 'تأكيد الموقع',
                    backgroundColor: AppColors.mainColor.withOpacity(0.8),
                    onPressed: _selectedLocation == null || _isLoadingLocation
                        ? null
                        : () {
                      // إرجاع الإحداثيات المختارة (LatLng) إلى الشاشة السابقة
                      Navigator.of(context).pop(_selectedLocation);
                    },
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: Text('تأكيد الموقع', style: TextStyle(fontSize: 18.sp)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// دالة مساعدة لجلب الموقع والتعامل مع الأذونات (من مستندات Geolocator الرسمية)
  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // التحقق من تفعيل خدمة الموقع
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('خدمات الموقع معطلة.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('تم رفض أذونات الموقع.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // الأذونات مرفوضة بشكل دائم
      return Future.error(
          'أذونات الموقع مرفوضة بشكل دائم، لا يمكننا طلب الموقع.');
    }

    // إذا تم منح الأذونات، احصل على الموقع
    return await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
  }
}
