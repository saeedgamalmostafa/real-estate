/// id : 15
/// title : "1212"
/// cityId : 1
/// cityLocalName : "جدة"
/// cityLatinName : "جدة"
/// regionId : 1
/// regionLocalName : "المنطقة 1"
/// regionLatinName : "المنطقة 1"
/// districtId : 1
/// districLocalName : "حي الريان"
/// districLatinName : "حي الريان"
/// eStatTypeLookupId : 1
/// eStatTypeLookupLocalName : "عقار خاص"
/// eStatTypeLookupLatinName : "عقار خاص"
/// stateTypeId : 1
/// stateTypeLocalName : "عمارة"
/// stateTypeLatinName : "عمارة"
/// deedTypeId : 1
/// deedTypeLocalName : "صك ملكية سكني"
/// deedTypeLatinName : "صك ملكية سكني"
/// area : 150
/// propertyFacadeId : 1
/// entranceTypeId : 1
/// entranceTypeLocalName : "مدخل مستقل"
/// entranceTypeLatinName : "مدخل مستقل"
/// streetCount : 2
/// streetWidth1 : 2
/// streetWidth2 : 2
/// streetWidth3 : 0
/// streetWidth4 : 0
/// apartmentCount : 0
/// price : 150
/// annualIncome : 150
/// details : "1313"
/// stateImgsCollection : "https://estate.dars360.com/FilesStorage/c4d8828e-3b34-460e-9f28-31ebcc84d575/c4d8828e-3b34-460e-9f28-31ebcc84d575.png"
/// approvedPlanImg : "https://estate.dars360.com/FilesStorage/026dfb20-a9f1-4848-b0b5-10dcd02bbc8b/026dfb20-a9f1-4848-b0b5-10dcd02bbc8b.png"
/// propertySketchImg : "https://estate.dars360.com/FilesStorage/355b8d7f-fe7b-45f4-acc5-a7f586b482cc/355b8d7f-fe7b-45f4-acc5-a7f586b482cc.jpg"
/// aerialPhotoImg : "https://estate.dars360.com/FilesStorage/5326707e-8f76-468e-9a2d-7c79134b86ff/5326707e-8f76-468e-9a2d-7c79134b86ff.png"
/// additionalFilesCollection : "https://estate.dars360.com/FilesStorage/eefe54f7-1cd0-4c1b-ab58-c2123cf3b93c/eefe54f7-1cd0-4c1b-ab58-c2123cf3b93c.jpg"
/// floorCount : 0
/// lat : 0
/// lng : 0

class PropertyDetailsModel {
  PropertyDetailsModel({
      this.id, 
      this.imageUrl,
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
      this.approvedPlanImg, 
      this.propertySketchImg, 
      this.aerialPhotoImg, 
      this.additionalFilesCollection, 
      this.floorCount, 
      this.lat, 
      this.address,
      this.rating,
      this.colorCode,
      this.lng,});

  PropertyDetailsModel.fromJson(dynamic json) {
    id = json['id'];
    imageUrl = json['imageUrl'];
    rating = json['rating'];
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
    approvedPlanImg = json['approvedPlanImg'];
    propertySketchImg = json['propertySketchImg'];
    aerialPhotoImg = json['aerialPhotoImg'];
    additionalFilesCollection = json['additionalFilesCollection'];
    floorCount = json['floorCount'];
    lat = json['lat'];
    lng = json['lng'];
    address = json['address'];
    colorCode = json['colorCode'];
  }
  num? id;
  String? imageUrl;
  String? rating;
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
  num? area;
  num? propertyFacadeId;
  num? entranceTypeId;
  String? entranceTypeLocalName;
  String? entranceTypeLatinName;
  String? address;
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
  String? approvedPlanImg;
  String? propertySketchImg;
  String? aerialPhotoImg;
  String? additionalFilesCollection;
  num? floorCount;
  num? lat;
  num? lng;
  String? colorCode;
PropertyDetailsModel copyWith({  num? id,
  String? rating,
  String? imageUrl,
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
  String? approvedPlanImg,
  String? propertySketchImg,
  String? aerialPhotoImg,
  String? additionalFilesCollection,
  String? address,
  num? floorCount,
  num? lat,
  num? lng,
  String? colorCode,
}) => PropertyDetailsModel(  id: id ?? this.id,
  imageUrl: imageUrl ?? this.imageUrl,
  title: title ?? this.title,
  rating: rating ?? this.rating,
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
  eStatTypeLookupLocalName: eStatTypeLookupLocalName ?? this.eStatTypeLookupLocalName,
  eStatTypeLookupLatinName: eStatTypeLookupLatinName ?? this.eStatTypeLookupLatinName,
  stateTypeId: stateTypeId ?? this.stateTypeId,
  stateTypeLocalName: stateTypeLocalName ?? this.stateTypeLocalName,
  stateTypeLatinName: stateTypeLatinName ?? this.stateTypeLatinName,
  deedTypeId: deedTypeId ?? this.deedTypeId,
  deedTypeLocalName: deedTypeLocalName ?? this.deedTypeLocalName,
  deedTypeLatinName: deedTypeLatinName ?? this.deedTypeLatinName,
  area: area ?? this.area,
  propertyFacadeId: propertyFacadeId ?? this.propertyFacadeId,
  entranceTypeId: entranceTypeId ?? this.entranceTypeId,
  entranceTypeLocalName: entranceTypeLocalName ?? this.entranceTypeLocalName,
  entranceTypeLatinName: entranceTypeLatinName ?? this.entranceTypeLatinName,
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
  approvedPlanImg: approvedPlanImg ?? this.approvedPlanImg,
  propertySketchImg: propertySketchImg ?? this.propertySketchImg,
  aerialPhotoImg: aerialPhotoImg ?? this.aerialPhotoImg,
  additionalFilesCollection: additionalFilesCollection ?? this.additionalFilesCollection,
  floorCount: floorCount ?? this.floorCount,
  lat: lat ?? this.lat,
  lng: lng ?? this.lng,
  address: address ?? this.address,
  colorCode: colorCode ?? this.colorCode,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['imageUrl'] = imageUrl;
    map['rating'] = rating;
    map['address'] = address;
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
    map['eStatTypeLookupId'] = eStatTypeLookupId;
    map['eStatTypeLookupLocalName'] = eStatTypeLookupLocalName;
    map['eStatTypeLookupLatinName'] = eStatTypeLookupLatinName;
    map['stateTypeId'] = stateTypeId;
    map['stateTypeLocalName'] = stateTypeLocalName;
    map['stateTypeLatinName'] = stateTypeLatinName;
    map['deedTypeId'] = deedTypeId;
    map['deedTypeLocalName'] = deedTypeLocalName;
    map['deedTypeLatinName'] = deedTypeLatinName;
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
    map['approvedPlanImg'] = approvedPlanImg;
    map['propertySketchImg'] = propertySketchImg;
    map['aerialPhotoImg'] = aerialPhotoImg;
    map['additionalFilesCollection'] = additionalFilesCollection;
    map['floorCount'] = floorCount;
    map['lat'] = lat;
    map['lng'] = lng;
    return map;
  }

}