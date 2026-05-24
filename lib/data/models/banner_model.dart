class BannerModel {
  final String id;
  final String title;
  final String imageUrl;
  final String actionUrl;

  BannerModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.actionUrl,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      imageUrl: json['imageUrl']?.toString() ?? '',
      actionUrl: json['actionUrl']?.toString() ?? '',
    );
  }
}
