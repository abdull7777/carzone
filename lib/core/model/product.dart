import 'package:carzone/core/model/provinces.dart';
import 'brands.dart';

class ProductListResponse {
  // قائمة السيارات المستلمة من حقل 'data'
  final List<ProductModel> data;

  // المصنع لإنشاء الكائن من خريطة JSON
  ProductListResponse.fromJson(Map<String, dynamic> json)
      : data = (json['data'] as List<dynamic>?)
      ?.map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
      .toList() ??
      [];
}

class ProductModel {
  final int id;
  final String title;
  final String description;
  final String modelCar;
  final String price; // تم الاحتفاظ به كـ String لأنه يأتي بصيغة عشرية كـ نص ("25000.00")
  final String carStatus;
  final String engineNumber; // تم الاحتفاظ به كـ String لأنه يأتي كـ نص
  final String fuelType;
  final String latitude;
  final String longitude;

  // 1. الخصائص التي نحتاجها للعرض (تظل ككائنات كاملة)
  final BrandModel? brand;
  final ProvinceModel? province;

  // 2. الخصائص المخفية لقراءة الـ IDs في حال لم يتم إرسال الكائن
  final int? _brandId;
  final int? _provinceId;

  final DateTime createdAt;
  final DateTime updatedAt;
  final String mainImageUrl;
  final String subImageUrl;

  // دالة مساعدة عامة للوصول إلى ID (إذا كان الكائن موجوداً أو لم يكن)
  int? get brandId => brand?.id ?? _brandId;
  int? get provinceId => province?.id ?? _provinceId;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.modelCar,
    required this.price,
    required this.carStatus,
    required this.engineNumber,
    required this.fuelType,
    required this.latitude,
    required this.longitude,
    this.brand,
    this.province,
    int? brandId,
    int? provinceId,
    required this.createdAt,
    required this.updatedAt,
    required this.mainImageUrl,
    required this.subImageUrl,
  }): _brandId = brandId, _provinceId = provinceId;

  // المصنع لإنشاء كائن ProductModel من خريطة JSON
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    // 1. تحليل الكائنات المعششة (Nesting) أولاً
    final Map<String, dynamic>? brandJson = json['brand'] as Map<String, dynamic>?;
    final BrandModel? brandModel = brandJson != null ? BrandModel.fromJson(brandJson) : null;

    final Map<String, dynamic>? provinceJson = json['province'] as Map<String, dynamic>?;
    final ProvinceModel? provinceModel = provinceJson != null ? ProvinceModel.fromJson(provinceJson) : null;

    // 2. تحليل المعرفات (IDs) تحسباً لعدم وجود الكائن الكامل
    final int? rawBrandId = json['brand_id'] as int?;
    final int? rawProvinceId = json['province_id'] as int?;

    return ProductModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      modelCar: json['model_car'] as String? ?? '',
      price: json['price'] as String? ?? '0.00',
      carStatus: json['car_status'] as String? ?? '',
      engineNumber: json['engine_number'] as String? ?? '',
      fuelType: json['fuel_type'] as String? ?? '',
      latitude: json['latitude'] as String? ?? '',
      longitude: json['longitude'] as String? ?? '',

      // تمرير الكائنات المحللة
      brand: brandModel,
      province: provinceModel,

      // تمرير الـ IDs المقروءة للخصائص المخفية
      brandId: rawBrandId,
      provinceId: rawProvinceId,

      // تحويل سلاسل التاريخ إلى كائن DateTime
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? '') ?? DateTime.now(),

      mainImageUrl: json['main_image_url'] as String? ?? '',
      subImageUrl: json['sub_image_url'] as String? ?? '',
    );
  }

  // دالة اختيارية لتحويل الكائن إلى JSON (مفيدة عند إرسال البيانات إلى API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'model_car': modelCar,
      'price': price,
      'car_status': carStatus,
      'engine_number': engineNumber,
      'fuel_type': fuelType,
      'latitude': latitude,
      'longitude': longitude,
      'brand_id': brandId,
      'province_id': provinceId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'main_image_url': mainImageUrl,
      'sub_image_url': subImageUrl,
    };
  }
}
