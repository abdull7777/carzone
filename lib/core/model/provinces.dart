class ProvinceListResponse {
  // قائمة المحافظات المستلمة من حقل 'data'
  final List<ProvinceModel> data;

  // المصنع لإنشاء الكائن من خريطة JSON
  ProvinceListResponse.fromJson(Map<String, dynamic> json)
      : data = (json['data'] as List<dynamic>?)
      ?.map((item) => ProvinceModel.fromJson(item as Map<String, dynamic>))
      .toList() ??
      [];
}

class ProvinceModel {
  final int id;
  final String name;
  final int parentId;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProvinceModel({
    required this.id,
    required this.name,
    required this.parentId,
    required this.createdAt,
    required this.updatedAt,
  });

  // المصنع لإنشاء كائن ProvinceModel من خريطة JSON
  factory ProvinceModel.fromJson(Map<String, dynamic> json) {
    return ProvinceModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      parentId: json['parent_id'] as int? ?? 0,

      // تحويل سلاسل التاريخ إلى كائن DateTime
      createdAt: DateTime.tryParse(json['created_at'] as String? ?? '') ?? DateTime.now(),
      updatedAt: DateTime.tryParse(json['updated_at'] as String? ?? '') ?? DateTime.now(),
    );
  }

  // دالة اختيارية لتحويل الكائن إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'parent_id': parentId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
