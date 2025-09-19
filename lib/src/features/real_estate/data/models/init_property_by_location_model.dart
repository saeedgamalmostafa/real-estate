/// regionId : 0
/// cityId : 0
/// districtId : 0

class InitPropertyByLocationModel {
  InitPropertyByLocationModel({
      this.regionId, 
      this.cityId, 
      this.districtId,});

  InitPropertyByLocationModel.fromJson(dynamic json) {
    regionId = json['regionId'];
    cityId = json['cityId'];
    districtId = json['districtId'];
  }
  num? regionId;
  num? cityId;
  num? districtId;
InitPropertyByLocationModel copyWith({  num? regionId,
  num? cityId,
  num? districtId,
}) => InitPropertyByLocationModel(  regionId: regionId ?? this.regionId,
  cityId: cityId ?? this.cityId,
  districtId: districtId ?? this.districtId,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['regionId'] = regionId;
    map['cityId'] = cityId;
    map['districtId'] = districtId;
    return map;
  }

}