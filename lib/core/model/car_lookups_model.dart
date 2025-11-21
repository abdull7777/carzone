// lib/core/model/car_lookups_model.dart

class CarLookupsModel {
  final List<String> fuelTypes;
  final List<String> carStatuses;
  final List<String> engineNumbers;

  CarLookupsModel({
    required this.fuelTypes,
    required this.carStatuses,
    required this.engineNumbers,
  });

  factory CarLookupsModel.fromJson(Map<String, dynamic> json) {
    // يتوقع أن يستلم جزء الـ 'lookups' من استجابة الـ API
    return CarLookupsModel(
      fuelTypes: List<String>.from(json['fuel_types'] ?? []),
      carStatuses: List<String>.from(json['car_statuses'] ?? []),
      engineNumbers: List<String>.from(json['engine_numbers'] ?? []),
    );
  }
}