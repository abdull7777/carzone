import 'package:flutter/material.dart';
class Car {
  String? id;
  String? imageUrl;
  String? title;
  String? description;
  String? model_car;
   String? price;
   String? location;
   String? car_status;
   String? engine_number;
   String? fuel_type;
   String? latitude;
   Color? statusColor;

  Car({
    required this.imageUrl,
     this.id,
    required this.title,
    required this.description,
    required this.model_car,
    required this.price,
    required this.location,
    required this.car_status,
    required this.engine_number,
    required this.fuel_type,
    required this.latitude,
    this.statusColor,
  });
  Car.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    imageUrl = json['imageUrl'];
    title = json['title'];
    description = json['description'];
    model_car = json['model_car'];
    price = json['price'];
    location = json['location'];
    car_status = json['car_status'];
    engine_number = json['engine_number'];
    fuel_type = json['fuel_type'];
    latitude = json['latitude'];
    statusColor = json['statusColor'];

  }
  Car copyWith({String? id, String? title, String? price, String? imageUrl,String? location,String? status}) {
    return Car(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      model_car: model_car ?? this.model_car,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      location:location ??this.location,
      car_status:car_status ??this.car_status,
      engine_number:engine_number ??this.engine_number,
      fuel_type:fuel_type ??this.fuel_type,
      latitude:latitude ??this.latitude,
    );
  }
}