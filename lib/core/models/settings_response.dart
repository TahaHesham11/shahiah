class SettingsResponse {
  final int? status;
  final String? message;
  final List<SettingsData>? data;

  SettingsResponse({this.status, this.message, this.data});

  factory SettingsResponse.fromJson(Map<String, dynamic> json) => SettingsResponse(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null ? [] : List<SettingsData>.from(json['data']!.map((x) => SettingsData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class SettingsData {
  final String? page;
  final String? key;
  final String? displayName;
  final String? type;
  final String? value;
  final String? link;
  final int? translated;
  final String? image;
  final String? thumbnail;

  SettingsData({
    this.page,
    this.key,
    this.displayName,
    this.type,
    this.value,
    this.link,
    this.translated,
    this.image,
    this.thumbnail,
  });

  factory SettingsData.fromJson(Map<String, dynamic> json) => SettingsData(
        page: json['page'],
        key: json['key'],
        displayName: json['display_name'],
        type: json['type'],
        value: json['value'],
        link: json['link'],
        translated: json['translated'],
        image: json['image'],
        thumbnail: json['thumbnail'],
      );

  Map<String, dynamic> toJson() => {
        'page': page,
        'key': key,
        'display_name': displayName,
        'type': type,
        'value': value,
        'link': link,
        'translated': translated,
        'image': image,
        'thumbnail': thumbnail,
      };
}
