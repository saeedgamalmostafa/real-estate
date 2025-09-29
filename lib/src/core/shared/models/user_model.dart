class UserModel {
  final int status;
  final int id;
  final String name;
  final String email;
  final String phoneNumber;
  final String companyName;
  final int cityId;
  final String? imgUrl;
  final List<int> roleIds;
  final String accessToken;

  UserModel({
    required this.status,
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.companyName,
    required this.cityId,
    required this.imgUrl,
    required this.roleIds,
    required this.accessToken,
  });

  /// ---- JSON Factory ----
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      status: json['status'] ?? 0,
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      companyName: json['companyName'] ?? '',
      cityId: json['cityId'] ?? 0,
      imgUrl: json['imgUrl'] ?? '',
      roleIds: (json['roleIds'] as List<dynamic>? ?? [])
          .map((e) => e as int)
          .toList(),
      accessToken: json['accessToken'] ?? '',
    );
  }

  /// ---- To JSON ----
  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'id': id,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'companyName': companyName,
      'cityId': cityId,
      'imgUrl': imgUrl,
      'roleIds': roleIds,
      'accessToken': accessToken,
    };
  }

  /// ---- Empty Safe Model ----
  factory UserModel.empty() {
    return UserModel(
      status: 0,
      id: 0,
      name: '',
      email: '',
      phoneNumber: '',
      companyName: '',
      cityId: 0,
      imgUrl: null,
      roleIds: const [],
      accessToken: '',
    );
  }
}
