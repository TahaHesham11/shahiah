class CategoriesResponse {
  final bool? success;
  final String? message;
  final CategoriesModel? data;

  CategoriesResponse({
    this.success,
    this.message,
    this.data,
  });

  factory CategoriesResponse.fromJson(Map<String, dynamic> json) => CategoriesResponse(
        success: json['success'],
        message: json['message'],
        data: json['data'] == null ? null : CategoriesModel.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data?.toJson(),
      };
}

class CategoriesModel {
  final List<CategoriesData>? data;

  CategoriesModel({
    this.data,
  });

  factory CategoriesModel.fromJson(Map<String, dynamic> json) => CategoriesModel(
        data:
            json['data'] == null ? [] : List<CategoriesData>.from(json['data']!.map((x) => CategoriesData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'data': data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class CategoriesData {
  final int? id;
  final String? name;
  final String? image;
  final String? createdAt;

  CategoriesData({this.id, this.name, this.image, this.createdAt});

  factory CategoriesData.fromJson(Map<String, dynamic> json) =>
      CategoriesData(id: json['id'], name: json['name'], image: json['image'], createdAt: json['created_at']);

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'image': image, 'created_at': createdAt};
}
