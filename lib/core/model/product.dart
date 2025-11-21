// lib/core/model/product.dart (مُعدَّل)

import 'package:carzone/core/model/provinces.dart';
import 'brands.dart';

class ProductListResponse {
  final List<ProductModel> data;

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
  final String modelCar; // يتطابق مع 'model' في JSON
  final String price;
  final String carStatus; // يتطابق مع 'condition' في JSON
  final String engineNumber; // يتطابق مع 'engine_cylinders' في JSON
  final String fuelType;
  final String latitude;
  final String longitude;

  final BrandModel? brand;
  final ProvinceModel? province;

  final int? _brandId;
  final int? _provinceId;

  final DateTime createdAt;
  final DateTime updatedAt;
  final String? mainImageUrl;
  final String? subImageUrl;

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
     this.mainImageUrl,
     this.subImageUrl,
  }): _brandId = brandId, _provinceId = provinceId;

  // المصنع لإنشاء كائن ProductModel من خريطة JSON
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic>? brandJson = json['brand'] as Map<String, dynamic>?;
    final BrandModel? brandModel = brandJson != null ? BrandModel.fromJson(brandJson) : null;

    final Map<String, dynamic>? provinceJson = json['province'] as Map<String, dynamic>?;
    final ProvinceModel? provinceModel = provinceJson != null ? ProvinceModel.fromJson(provinceJson) : null;

    final int? rawBrandId = json['brand_id'] as int?;
    final int? rawProvinceId = json['province_id'] as int?;

    // تحليل التاريخ من حقول created_at و updated_at غير المتاحة في الاستجابة المرسلة
    // إذا كانت غير موجودة، سنستخدم وقت التنفيذ الحالي
    final DateTime createdAt = DateTime.tryParse(json['created_at'] as String? ?? '') ?? DateTime.now();
    final DateTime updatedAt = DateTime.tryParse(json['updated_at'] as String? ?? '') ?? DateTime.now();

    // استخراج الروابط من كائن Images
    final Map<String, dynamic>? imagesJson = json['images'] as Map<String, dynamic>?;
    final String mainImageUrl = imagesJson?['main_image'] as String? ?? '';
    final String subImageUrl = imagesJson?['sub_image'] as String? ?? '';


    return ProductModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      modelCar: json['model'] as String? ?? '', // 🚀 مفتاح 'model'
      price: json['price'] as String? ?? '0.00',
      carStatus: json['condition'] as String? ?? '', // 🚀 مفتاح 'condition'
      engineNumber: json['engine_cylinders'] as String? ?? '', // 🚀 مفتاح 'engine_cylinders'
      fuelType: json['fuel_type'] as String? ?? '',
      latitude: json['latitude'] as String? ?? '',
      longitude: json['longitude'] as String? ?? '',

      brand: brandModel,
      province: provinceModel,

      brandId: rawBrandId,
      provinceId: rawProvinceId,

      createdAt: createdAt,
      updatedAt: updatedAt,

      mainImageUrl: mainImageUrl, // 🚀 تم استخراجه من كائن images
      subImageUrl: subImageUrl,   // 🚀 تم استخراجه من كائن images
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'model': modelCar,
      'price': price,
      'condition': carStatus,
      'engine_cylinders': engineNumber,
      'fuel_type': fuelType,
      'latitude': latitude,
      'longitude': longitude,
      'brand_id': brandId,
      'province_id': provinceId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'images': {
        'main_image': mainImageUrl,
        'sub_image': subImageUrl,
      },
    };
  }
}