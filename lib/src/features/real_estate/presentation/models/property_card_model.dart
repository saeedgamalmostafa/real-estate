import 'package:flutter/material.dart';

class PropertyCardModel {
  final String id;
  final String imageUrl;
  final String type;
  final String title;
  final double price;
  final double rating;
  final String address;
  final double area;
  final int rooms;
  final int livingRooms;
  final VoidCallback? onTap;

  const PropertyCardModel({
    required this.id,
    required this.imageUrl,
    required this.type,
    required this.title,
    required this.price,
    this.rating = 0.0,
    required this.address,
    required this.area,
    required this.rooms,
    this.livingRooms = 1,
    this.onTap,
  });

  // Factory method to create a mock property for testing
  factory PropertyCardModel.mock({VoidCallback? onTap}) {
    return PropertyCardModel(
      id: '1',
      imageUrl:
          'https://images.unsplash.com/photo-1600585154526-990dced4db0d?q=80&w=1200',
      type: 'فلل',
      title: 'عمارة سكنية',
      price: 953365.21,
      rating: 4.3,
      address: 'شارع المدينة المنورة',
      area: 350,
      rooms: 5,
      livingRooms: 1,
      onTap: onTap,
    );
  }

  // Copy with method for immutability
  PropertyCardModel copyWith({
    String? id,
    String? imageUrl,
    String? type,
    String? title,
    double? price,
    double? rating,
    String? address,
    double? area,
    int? rooms,
    int? livingRooms,
    VoidCallback? onTap,
  }) {
    return PropertyCardModel(
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      type: type ?? this.type,
      title: title ?? this.title,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      address: address ?? this.address,
      area: area ?? this.area,
      rooms: rooms ?? this.rooms,
      livingRooms: livingRooms ?? this.livingRooms,
      onTap: onTap ?? this.onTap,
    );
  }
}
