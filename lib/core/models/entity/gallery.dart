class GalleryModel {
  final int? id;
  final String? url, thumbnail;

  GalleryModel({this.id, this.url, this.thumbnail});

  factory GalleryModel.fromJson(Map<String, dynamic> json) {
    return GalleryModel(
      id: json['id'],
      url: json['url'],
      thumbnail: json['thumbnail'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['url'] = url;
    data['thumbnail'] = thumbnail;
    return data;
  }
}
