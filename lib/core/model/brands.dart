class BrandListResponse {
  // قائمة الماركات المستلمة من حقل 'data'
  final List<BrandModel> data;

  // المصنع لإنشاء الكائن من خريطة JSON
  BrandListResponse.fromJson(Map<String, dynamic> json)
      : data = (json['data'] as List<dynamic>?)
      ?.map((item) => BrandModel.fromJson(item as Map<String, dynamic>))
      .toList() ??
      [];
}

class BrandModel {
  final int id;
  final String name;
  final DateTime createdAt;
  final DateTime updatedAt;
  // قائمة الصور أو الوسائط التابعة للماركة
  final List<MediaModel> media;

  BrandModel({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.media,
  });

  // المصنع لإنشاء كائن BrandModel من خريطة JSON
  factory BrandModel.fromJson(Map<String, dynamic> json) {
    // معالجة قائمة 'media'
    final List<MediaModel> mediaList = (json['media'] as List<dynamic>?)
        ?.map((item) => MediaModel.fromJson(item as Map<String, dynamic>))
        .toList() ??
        [];

    return BrandModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',

      // تحويل سلاسل التاريخ إلى كائن DateTime
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? '') ?? DateTime.now(),

      media: mediaList,
    );
  }

  // دالة اختيارية لتحويل الكائن إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'media': media.map((m) => m.toJson()).toList(),
    };
  }
}

class MediaModel {
  final String url;

  MediaModel({required this.url});

  factory MediaModel.fromJson(Map<String, dynamic> json) {
    return MediaModel(
      url: json['url'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
    };
  }
}