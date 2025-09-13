class DataModel {
  final int id;
  final String localName;
  final String? latinName;
  final String? colorCode;

  const DataModel({
    required this.id,
    required this.localName,
    this.latinName,
    this.colorCode,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) {
    return DataModel(
      id: json['id'] as int,
      localName: json['localName'] as String,
      latinName: json['latinName'] as String?,
      colorCode: json['colorCode'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'localName': localName,
      'latinName': latinName,
      'colorCode': colorCode,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DataModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => localName;
}
