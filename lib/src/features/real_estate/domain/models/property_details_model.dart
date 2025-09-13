import 'package:equatable/equatable.dart';

class PropertyDetailsModel extends Equatable {
  final int? id;
  final String? propertyName;
  final String? description;
  final double? area;
  final double? price;
  final double? annualIncome;
  
  // Lookup IDs
  final int? eStatTypeLookupId;
  final int? propertyTypeLookupId;
  final int? deedTypeLookupId;
  final int? propertyFacadeId;
  final int? entranceTypeId;
  final int? regionId;
  final int? cityId;
  final int? neighborhoodId;
  
  // Localized names
  final String? eStatTypeLookupLocalName;
  final String? eStatTypeLookupLatinName;
  final String? propertyTypeLookupLocalName;
  final String? propertyTypeLookupLatinName;
  final String? deedTypeLocalName;
  final String? deedTypeLatinName;
  final String? propertyFacadeLocalName;
  final String? propertyFacadeLatinName;
  final String? entranceTypeLocalName;
  final String? entranceTypeLatinName;
  final String? regionName;
  final String? cityName;
  final String? neighborhoodName;
  
  // Files
  final List<String> imageUrls;
  final List<String> attachmentUrls;

  const PropertyDetailsModel({
    this.id,
    this.propertyName,
    this.description,
    this.area,
    this.price,
    this.annualIncome,
    this.eStatTypeLookupId,
    this.propertyTypeLookupId,
    this.deedTypeLookupId,
    this.propertyFacadeId,
    this.entranceTypeId,
    this.regionId,
    this.cityId,
    this.neighborhoodId,
    this.eStatTypeLookupLocalName,
    this.eStatTypeLookupLatinName,
    this.propertyTypeLookupLocalName,
    this.propertyTypeLookupLatinName,
    this.deedTypeLocalName,
    this.deedTypeLatinName,
    this.propertyFacadeLocalName,
    this.propertyFacadeLatinName,
    this.entranceTypeLocalName,
    this.entranceTypeLatinName,
    this.regionName,
    this.cityName,
    this.neighborhoodName,
    this.imageUrls = const [],
    this.attachmentUrls = const [],
  });

  factory PropertyDetailsModel.fromJson(Map<String, dynamic> json) {
    return PropertyDetailsModel(
      id: json['id'] as int?,
      propertyName: json['propertyName'] as String?,
      description: json['description'] as String?,
      area: json['area']?.toDouble(),
      price: json['price']?.toDouble(),
      annualIncome: json['annualIncome']?.toDouble(),
      eStatTypeLookupId: json['eStatTypeLookupId'] as int?,
      propertyTypeLookupId: json['propertyTypeLookupId'] as int?,
      deedTypeLookupId: json['deedTypeLookupId'] as int?,
      propertyFacadeId: json['propertyFacadeId'] as int?,
      entranceTypeId: json['entranceTypeId'] as int?,
      regionId: json['regionId'] as int?,
      cityId: json['cityId'] as int?,
      neighborhoodId: json['neighborhoodId'] as int?,
      eStatTypeLookupLocalName: json['eStatTypeLookupLocalName'] as String?,
      eStatTypeLookupLatinName: json['eStatTypeLookupLatinName'] as String?,
      propertyTypeLookupLocalName: json['propertyTypeLookupLocalName'] as String?,
      propertyTypeLookupLatinName: json['propertyTypeLookupLatinName'] as String?,
      deedTypeLocalName: json['deedTypeLocalName'] as String?,
      deedTypeLatinName: json['deedTypeLatinName'] as String?,
      propertyFacadeLocalName: json['propertyFacadeLocalName'] as String?,
      propertyFacadeLatinName: json['propertyFacadeLatinName'] as String?,
      entranceTypeLocalName: json['entranceTypeLocalName'] as String?,
      entranceTypeLatinName: json['entranceTypeLatinName'] as String?,
      regionName: json['regionName'] as String?,
      cityName: json['cityName'] as String?,
      neighborhoodName: json['neighborhoodName'] as String?,
      imageUrls: (json['imageUrls'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      attachmentUrls: (json['attachmentUrls'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'propertyName': propertyName,
      'description': description,
      'area': area,
      'price': price,
      'annualIncome': annualIncome,
      'eStatTypeLookupId': eStatTypeLookupId,
      'propertyTypeLookupId': propertyTypeLookupId,
      'deedTypeLookupId': deedTypeLookupId,
      'propertyFacadeId': propertyFacadeId,
      'entranceTypeId': entranceTypeId,
      'regionId': regionId,
      'cityId': cityId,
      'neighborhoodId': neighborhoodId,
      'eStatTypeLookupLocalName': eStatTypeLookupLocalName,
      'eStatTypeLookupLatinName': eStatTypeLookupLatinName,
      'propertyTypeLookupLocalName': propertyTypeLookupLocalName,
      'propertyTypeLookupLatinName': propertyTypeLookupLatinName,
      'deedTypeLocalName': deedTypeLocalName,
      'deedTypeLatinName': deedTypeLatinName,
      'propertyFacadeLocalName': propertyFacadeLocalName,
      'propertyFacadeLatinName': propertyFacadeLatinName,
      'entranceTypeLocalName': entranceTypeLocalName,
      'entranceTypeLatinName': entranceTypeLatinName,
      'regionName': regionName,
      'cityName': cityName,
      'neighborhoodName': neighborhoodName,
      'imageUrls': imageUrls,
      'attachmentUrls': attachmentUrls,
    };
  }

  @override
  List<Object?> get props => [
        id,
        propertyName,
        description,
        area,
        price,
        annualIncome,
        eStatTypeLookupId,
        propertyTypeLookupId,
        deedTypeLookupId,
        propertyFacadeId,
        entranceTypeId,
        regionId,
        cityId,
        neighborhoodId,
        eStatTypeLookupLocalName,
        eStatTypeLookupLatinName,
        propertyTypeLookupLocalName,
        propertyTypeLookupLatinName,
        deedTypeLocalName,
        deedTypeLatinName,
        propertyFacadeLocalName,
        propertyFacadeLatinName,
        entranceTypeLocalName,
        entranceTypeLatinName,
        regionName,
        cityName,
        neighborhoodName,
        imageUrls,
        attachmentUrls,
      ];
}
