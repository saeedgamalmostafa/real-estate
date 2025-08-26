class DataModel {
  final int id;
  final String localName;

  const DataModel({
    required this.id,
    required this.localName,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) {
    return DataModel(
      id: json['id'] ?? 0,
      localName: json['localName'] ?? '',
    );
  }

  /// Empty factory (for safe initialization)
  factory DataModel.empty() => const DataModel(id: 0, localName: '');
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
