class CityModel {
  final int id;
  final String localName;

  const CityModel({
    required this.id,
    required this.localName,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'] ?? 0,
      localName: json['localName'] ?? '',
    );
  }

  /// Empty factory (for safe initialization)
  factory CityModel.empty() => const CityModel(id: 0, localName: '');
}

class TermsModel {
  final int id;
  final String localName;
  final String latinName;

  const TermsModel({
    required this.id,
    required this.localName,
    required this.latinName,
  });

  factory TermsModel.fromJson(Map<String, dynamic> json) {
    return TermsModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      localName: (json['localName'] ?? '').toString(),
      latinName: (json['latinName'] ?? '').toString(),
    );
  }
}
