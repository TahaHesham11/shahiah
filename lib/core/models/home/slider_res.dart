class SliderResponse {
  final bool? success;
  final String? message;
  final List<SliderData>? data;

  SliderResponse({this.success, this.message, this.data});

  factory SliderResponse.fromJson(Map<String, dynamic> json) => SliderResponse(
        success: json['success'],
        message: json['message'],
        data: json['data'] == null ? [] : List<SliderData>.from(json['data']!.map((x) => SliderData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class SliderData {
  final int? id;
  final String? title;
  final String? image;
  final dynamic link;

  SliderData({
    this.id,
    this.title,
    this.image,
    this.link,
  });

  factory SliderData.fromJson(Map<String, dynamic> json) => SliderData(
        id: json['id'],
        title: json['title'],
        image: json['image'],
        link: json['link'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'image': image,
        'link': link,
      };
}
