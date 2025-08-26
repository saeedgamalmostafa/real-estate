part of '../imports/data_imports.dart';

class SubscriptionsModel {
  final int id;
  final String localName;
  final String latinName;
  final int dayDuration;
  final double price;
  final List<SubscriptionFeature> subscriptionsFeatures;

  const SubscriptionsModel({
    required this.id,
    required this.localName,
    required this.latinName,
    required this.dayDuration,
    required this.price,
    required this.subscriptionsFeatures,
  });

  factory SubscriptionsModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionsModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      localName: (json['localName'] ?? '').toString(),
      latinName: (json['latinName'] ?? '').toString(),
      dayDuration: (json['dayDuration'] as num?)?.toInt() ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      subscriptionsFeatures: (json['subscriptionsFeatures'] as List<dynamic>? ??
              [])
          .map((e) => SubscriptionFeature.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class SubscriptionFeature {
  final int id;
  final String localName;
  final String latinName;

  const SubscriptionFeature({
    required this.id,
    required this.localName,
    required this.latinName,
  });

  factory SubscriptionFeature.fromJson(Map<String, dynamic> json) {
    return SubscriptionFeature(
      id: (json['id'] as num?)?.toInt() ?? 0,
      localName: (json['localName'] ?? '').toString(),
      latinName: (json['latinName'] ?? '').toString(),
    );
  }
}
