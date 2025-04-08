class SettingsResponse {
  final bool? success;
  final String? message;
  final List<SettingsData>? data;

  SettingsResponse({this.success, this.message, this.data});

  factory SettingsResponse.fromJson(Map<String, dynamic> json) => SettingsResponse(
        success: json['success'],
        message: json['message'],
        data: json['data'] == null ? [] : List<SettingsData>.from(json['data']!.map((x) => SettingsData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class SettingsData {
  final int? id;
  final String? key;
  final String? page;
  final String? type;
  final String? image;
  final String? value;

  SettingsData({this.id, this.key, this.page, this.type, this.image, this.value});

  factory SettingsData.fromJson(Map<String, dynamic> json) => SettingsData(
        id: json['id'],
        key: json['key'],
        page: json['page'],
        type: json['type'],
        image: json['image'],
        value: json['value'].toString(),
      );

  Map<String, dynamic> toJson() => {'id': id, 'key': key, 'page': page, 'type': type, 'image': image, 'value': value};
}
