import 'dart:io';

class PropertyDetailsModel {
  PropertyDetailsModel({
    this.id,
    this.title,
    this.cityId,
    this.cityLocalName,
    this.cityLatinName,
    this.regionId,
    this.regionLocalName,
    this.regionLatinName,
    this.districtId,
    this.districLocalName,
    this.districLatinName,
    this.eStatTypeLookupId,
    this.eStatTypeLookupLocalName,
    this.eStatTypeLookupLatinName,
    this.stateTypeId,
    this.stateTypeLocalName,
    this.stateTypeLatinName,
    this.deedTypeId,
    this.deedTypeLocalName,
    this.deedTypeLatinName,
    this.apartmentList,
    this.area,
    this.propertyFacadeId,
    this.entranceTypeId,
    this.entranceTypeLocalName,
    this.entranceTypeLatinName,
    this.streetCount,
    this.streetWidth1,
    this.streetWidth2,
    this.streetWidth3,
    this.streetWidth4,
    this.apartmentCount,
    this.price,
    this.annualIncome,
    this.details,
    this.stateImgsCollection,
    this.imgList,
    this.approvedPlanImg,
    this.propertySketchImg,
    this.aerialPhotoImg,
    this.additionalFilesCollection,
    this.floorCount,
    this.lat,
    this.lng,
    this.colorCode,
  });

  PropertyDetailsModel.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    cityId = json['cityId'];
    cityLocalName = json['cityLocalName'];
    cityLatinName = json['cityLatinName'];
    regionId = json['regionId'];
    regionLocalName = json['regionLocalName'];
    regionLatinName = json['regionLatinName'];
    districtId = json['districtId'];
    districLocalName = json['districLocalName'];
    districLatinName = json['districLatinName'];
    eStatTypeLookupId = json['eStatTypeLookupId'];
    eStatTypeLookupLocalName = json['eStatTypeLookupLocalName'];
    eStatTypeLookupLatinName = json['eStatTypeLookupLatinName'];
    stateTypeId = json['stateTypeId'];
    stateTypeLocalName = json['stateTypeLocalName'];
    stateTypeLatinName = json['stateTypeLatinName'];
    deedTypeId = json['deedTypeId'];
    deedTypeLocalName = json['deedTypeLocalName'];
    deedTypeLatinName = json['deedTypeLatinName'];
    if (json['apartmentList'] != null) {
      apartmentList = [];
      json['apartmentList'].forEach((v) {
        apartmentList?.add(ApartmentListItem.fromJson(v));
      });
    }
    area = json['area'];
    propertyFacadeId = json['propertyFacadeId'];
    entranceTypeId = json['entranceTypeId'];
    entranceTypeLocalName = json['entranceTypeLocalName'];
    entranceTypeLatinName = json['entranceTypeLatinName'];
    streetCount = json['streetCount'];
    streetWidth1 = json['streetWidth1'];
    streetWidth2 = json['streetWidth2'];
    streetWidth3 = json['streetWidth3'];
    streetWidth4 = json['streetWidth4'];
    apartmentCount = json['apartmentCount'];
    price = json['price'];
    annualIncome = json['annualIncome'];
    details = json['details'];
    stateImgsCollection = json['stateImgsCollection'];
    imgList = json['imgList'] != null ? json['imgList'].cast<String>() : [];
    approvedPlanImg = json['approvedPlanImg'];
    propertySketchImg = json['propertySketchImg'];
    aerialPhotoImg = json['aerialPhotoImg'];
    additionalFilesCollection = json['additionalFilesCollection'];
    floorCount = json['floorCount'];
    lat = json['lat'];
    lng = json['lng'];
    colorCode = json['colorCode'];
  }
  num? id;
  String? title;
  num? cityId;
  String? cityLocalName;
  String? cityLatinName;
  num? regionId;
  String? regionLocalName;
  String? regionLatinName;
  num? districtId;
  String? districLocalName;
  String? districLatinName;
  num? eStatTypeLookupId;
  String? eStatTypeLookupLocalName;
  String? eStatTypeLookupLatinName;
  num? stateTypeId;
  String? stateTypeLocalName;
  String? stateTypeLatinName;
  num? deedTypeId;
  String? deedTypeLocalName;
  String? deedTypeLatinName;
  List<ApartmentListItem>? apartmentList;
  num? area;
  num? propertyFacadeId;
  num? entranceTypeId;
  String? entranceTypeLocalName;
  String? entranceTypeLatinName;
  num? streetCount;
  num? streetWidth1;
  num? streetWidth2;
  num? streetWidth3;
  num? streetWidth4;
  num? apartmentCount;
  num? price;
  num? annualIncome;
  String? details;
  String? stateImgsCollection;
  List<String>? imgList;
  String? approvedPlanImg;
  String? propertySketchImg;
  String? aerialPhotoImg;
  String? additionalFilesCollection;
  num? floorCount;
  num? lat;
  num? lng;
  String? colorCode;
  PropertyDetailsModel copyWith({
    num? id,
    String? title,
    num? cityId,
    String? cityLocalName,
    String? cityLatinName,
    num? regionId,
    String? regionLocalName,
    String? regionLatinName,
    num? districtId,
    String? districLocalName,
    String? districLatinName,
    num? eStatTypeLookupId,
    String? eStatTypeLookupLocalName,
    String? eStatTypeLookupLatinName,
    num? stateTypeId,
    String? stateTypeLocalName,
    String? stateTypeLatinName,
    num? deedTypeId,
    String? deedTypeLocalName,
    String? deedTypeLatinName,
    List<ApartmentListItem>? apartmentList,
    num? area,
    num? propertyFacadeId,
    num? entranceTypeId,
    String? entranceTypeLocalName,
    String? entranceTypeLatinName,
    num? streetCount,
    num? streetWidth1,
    num? streetWidth2,
    num? streetWidth3,
    num? streetWidth4,
    num? apartmentCount,
    num? price,
    num? annualIncome,
    String? details,
    String? stateImgsCollection,
    List<String>? imgList,
    String? approvedPlanImg,
    String? propertySketchImg,
    String? aerialPhotoImg,
    String? additionalFilesCollection,
    num? floorCount,
    num? lat,
    num? lng,
    String? colorCode,
  }) =>
      PropertyDetailsModel(
        id: id ?? this.id,
        title: title ?? this.title,
        cityId: cityId ?? this.cityId,
        cityLocalName: cityLocalName ?? this.cityLocalName,
        cityLatinName: cityLatinName ?? this.cityLatinName,
        regionId: regionId ?? this.regionId,
        regionLocalName: regionLocalName ?? this.regionLocalName,
        regionLatinName: regionLatinName ?? this.regionLatinName,
        districtId: districtId ?? this.districtId,
        districLocalName: districLocalName ?? this.districLocalName,
        districLatinName: districLatinName ?? this.districLatinName,
        eStatTypeLookupId: eStatTypeLookupId ?? this.eStatTypeLookupId,
        eStatTypeLookupLocalName:
            eStatTypeLookupLocalName ?? this.eStatTypeLookupLocalName,
        eStatTypeLookupLatinName:
            eStatTypeLookupLatinName ?? this.eStatTypeLookupLatinName,
        stateTypeId: stateTypeId ?? this.stateTypeId,
        stateTypeLocalName: stateTypeLocalName ?? this.stateTypeLocalName,
        stateTypeLatinName: stateTypeLatinName ?? this.stateTypeLatinName,
        deedTypeId: deedTypeId ?? this.deedTypeId,
        deedTypeLocalName: deedTypeLocalName ?? this.deedTypeLocalName,
        deedTypeLatinName: deedTypeLatinName ?? this.deedTypeLatinName,
        apartmentList: apartmentList ?? this.apartmentList,
        area: area ?? this.area,
        propertyFacadeId: propertyFacadeId ?? this.propertyFacadeId,
        entranceTypeId: entranceTypeId ?? this.entranceTypeId,
        entranceTypeLocalName:
            entranceTypeLocalName ?? this.entranceTypeLocalName,
        entranceTypeLatinName:
            entranceTypeLatinName ?? this.entranceTypeLatinName,
        streetCount: streetCount ?? this.streetCount,
        streetWidth1: streetWidth1 ?? this.streetWidth1,
        streetWidth2: streetWidth2 ?? this.streetWidth2,
        streetWidth3: streetWidth3 ?? this.streetWidth3,
        streetWidth4: streetWidth4 ?? this.streetWidth4,
        apartmentCount: apartmentCount ?? this.apartmentCount,
        price: price ?? this.price,
        annualIncome: annualIncome ?? this.annualIncome,
        details: details ?? this.details,
        stateImgsCollection: stateImgsCollection ?? this.stateImgsCollection,
        imgList: imgList ?? this.imgList,
        approvedPlanImg: approvedPlanImg ?? this.approvedPlanImg,
        propertySketchImg: propertySketchImg ?? this.propertySketchImg,
        aerialPhotoImg: aerialPhotoImg ?? this.aerialPhotoImg,
        additionalFilesCollection:
            additionalFilesCollection ?? this.additionalFilesCollection,
        floorCount: floorCount ?? this.floorCount,
        lat: lat ?? this.lat,
        lng: lng ?? this.lng,
        colorCode: colorCode ?? this.colorCode,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['cityId'] = cityId;
    map['cityLocalName'] = cityLocalName;
    map['cityLatinName'] = cityLatinName;
    map['regionId'] = regionId;
    map['regionLocalName'] = regionLocalName;
    map['regionLatinName'] = regionLatinName;
    map['districtId'] = districtId;
    map['districLocalName'] = districLocalName;
    map['districLatinName'] = districLatinName;
    map['eStatTypeLookup'] = eStatTypeLookupId;
    map['eStatTypeLookupLocalName'] = eStatTypeLookupLocalName;
    map['eStatTypeLookupLatinName'] = eStatTypeLookupLatinName;
    map['stateTypeId'] = stateTypeId;
    map['stateTypeLocalName'] = stateTypeLocalName;
    map['stateTypeLatinName'] = stateTypeLatinName;
    map['deedType'] = deedTypeId;
    map['deedTypeLocalName'] = deedTypeLocalName;
    map['deedTypeLatinName'] = deedTypeLatinName;
    if (apartmentList != null) {
      map['apartmentList'] = apartmentList?.map((v) => v.toJson()).toList();
    }
    map['area'] = area;
    map['propertyFacadeId'] = propertyFacadeId;
    map['entranceTypeId'] = entranceTypeId;
    map['entranceTypeLocalName'] = entranceTypeLocalName;
    map['entranceTypeLatinName'] = entranceTypeLatinName;
    map['streetCount'] = streetCount;
    map['streetWidth1'] = streetWidth1;
    map['streetWidth2'] = streetWidth2;
    map['streetWidth3'] = streetWidth3;
    map['streetWidth4'] = streetWidth4;
    map['apartmentCount'] = apartmentCount;
    map['price'] = price;
    map['annualIncome'] = annualIncome;
    map['details'] = details;
    map['stateImgsCollection'] = stateImgsCollection;
    map['imgList'] = imgList;
    map['approvedPlanImg'] = approvedPlanImg;
    map['propertySketchImg'] = propertySketchImg;
    map['aerialPhotoImg'] = aerialPhotoImg;
    map['additionalFilesCollection'] = additionalFilesCollection;
    map['floorCount'] = floorCount;
    map['lat'] = lat;
    map['lng'] = lng;
    map['colorCode'] = colorCode;
    return map;
  }
}

class ApartmentListItem {
  ApartmentListItem({
    this.realEstateId,
    this.title,
    this.unitNumber,
    this.unitFace,
    this.area,
    this.customerName,
    this.customerPhone,
    this.price,
    this.unitCount,
    this.bathroomCount,
    this.id,
    this.apartmentState,
    this.images,
  });

  ApartmentListItem.fromJson(dynamic json) {
    realEstateId = json['realEstateId'];
    title = json['title'];
    unitNumber = json['unitNumber'];
    unitFace = json['unitFace'];
    area = json['area'];
    customerName = json['customerName'];
    customerPhone = json['customerPhone'];
    price = json['price'];
    unitCount = json['unitCount'];
    bathroomCount = json['bathroomCount'];
    apartmentState = json['apartmentState'];
    id = json['id'];
    images = json['Imgs'];
  }
  num? realEstateId;
  String? title;
  num? unitNumber;
  String? unitFace;
  num? area;
  String? customerName;
  String? customerPhone;
  num? price;
  num? unitCount;
  num? bathroomCount;
  num? apartmentState;
  num? id;
  List<File>? images;
  ApartmentListItem copyWith({
    num? realEstateId,
    String? title,
    num? unitNumber,
    String? unitFace,
    num? area,
    String? customerName,
    String? customerPhone,
    num? price,
    num? unitCount,
    num? bathroomCount,
    num? apartmentState,
    num? id,
    List<File>? images,
  }) =>
      ApartmentListItem(
        realEstateId: realEstateId ?? this.realEstateId,
        title: title ?? this.title,
        unitNumber: unitNumber ?? this.unitNumber,
        unitFace: unitFace ?? this.unitFace,
        area: area ?? this.area,
        customerName: customerName ?? this.customerName,
        customerPhone: customerPhone ?? this.customerPhone,
        price: price ?? this.price,
        unitCount: unitCount ?? this.unitCount,
        bathroomCount: bathroomCount ?? this.bathroomCount,
        apartmentState: apartmentState ?? this.apartmentState,
        id: id ?? this.id,
        images: images ?? this.images,
      );
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['realEstateId'] = realEstateId;
    map['title'] = title;
    map['unitNumber'] = unitNumber;
    map['unitFace'] = unitFace;
    // Convert area to int if it's not null
    map['area'] = area?.toInt();
    map['customerName'] = customerName;
    map['customerPhone'] = customerPhone;
    // Ensure price is sent as a number, not a string
    map['price'] = price?.toDouble();
    map['unitCount'] = unitCount?.toInt();
    map['bathroomCount'] = bathroomCount?.toInt();
    map['apartmentState'] = apartmentState?.toInt();
    map['id'] = id?.toInt();
    map['Imgs'] = images;
    return map;
  }
}
