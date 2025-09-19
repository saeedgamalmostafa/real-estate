import 'package:equatable/equatable.dart';

class ConvertedLinkModel extends Equatable {
  final int id;
  final String title;
  final String url;
  final bool isAdded;
  final String? imageUrl;
  final double? lat;
  final double? lng;

  const ConvertedLinkModel({
    required this.id,
    required this.title,
    required this.url,
    this.isAdded = false,
    this.imageUrl,
    this.lat,
    this.lng,
  });

  factory ConvertedLinkModel.fromJson(Map<String, dynamic> json) {
    // Extract lat and lng from URL if available
    double? lat, lng;
    final url = json['url'] as String?;
    
    if (url != null) {
      try {
        final latLngMatch = RegExp(r'@(-?\d+\.\d+),(-?\d+\.\d+)').firstMatch(url);
        if (latLngMatch != null) {
          lat = double.tryParse(latLngMatch.group(1) ?? '');
          lng = double.tryParse(latLngMatch.group(2) ?? '');
        }
      } catch (e) {
        // If parsing fails, lat and lng will remain null
      }
    }

    return ConvertedLinkModel(
      id: json['id'] as int,
      title: json['title'] as String,
      url: json['url'] as String,
      isAdded: json['isAdded'] as bool? ?? false,
      lat: lat,
      lng: lng,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'url': url,
        'isAdded': isAdded,
      };

  ConvertedLinkModel copyWith({
    int? id,
    String? title,
    String? url,
    bool? isAdded,
    String? imageUrl,
    double? lat,
    double? lng,
  }) {
    return ConvertedLinkModel(
      id: id ?? this.id,
      title: title ?? this.title,
      url: url ?? this.url,
      isAdded: isAdded ?? this.isAdded,
      imageUrl: imageUrl ?? this.imageUrl,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }

  @override
  List<Object?> get props => [id, title, url, isAdded, imageUrl, lat, lng];
}
