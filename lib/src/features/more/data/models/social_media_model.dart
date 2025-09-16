class SocialMediaModel {
  final int id;
  final String img;
  final String url;
  final String title;
  final bool isSocial;

  SocialMediaModel({
    required this.id,
    required this.img,
    required this.url,
    required this.title,
    required this.isSocial,
  });

  factory SocialMediaModel.fromJson(Map<String, dynamic> json) {
    return SocialMediaModel(
      id: json['id'] as int,
      img: json['img'] as String,
      url: json['url'] as String,
      title: json['title'] as String,
      isSocial: json['isSocial'] as bool,
    );
  }
}
