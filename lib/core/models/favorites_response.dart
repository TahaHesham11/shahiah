class FavoritesResponse {
  final bool? success;
  final String? message;
  final FavoritesData? data;

  FavoritesResponse({this.success, this.message, this.data});

  factory FavoritesResponse.fromJson(Map<String, dynamic> json) => FavoritesResponse(
        success: json['success'],
        message: json['message'],
        data: json['data'] == null ? null : FavoritesData.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data?.toJson(),
      };
}

class FavoritesData {
  final List<FavoritesModel>? data;

  FavoritesData({this.data});

  factory FavoritesData.fromJson(Map<String, dynamic> json) => FavoritesData(
        data:
            json['data'] == null ? [] : List<FavoritesModel>.from(json['data']!.map((x) => FavoritesModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'data': data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class FavoritesModel {
  final int? id;
  final String? name;
  final String? city;
  final List<String>? categories;
  final String? image;
  final String? thumbnail;
  final bool? isAvailable;

  FavoritesModel({
    this.id,
    this.name,
    this.city,
    this.categories,
    this.image,
    this.thumbnail,
    this.isAvailable,
  });

  factory FavoritesModel.fromJson(Map<String, dynamic> json) => FavoritesModel(
        id: json['id'],
        name: json['name'],
        city: json['city'],
        categories: json['categories'] == null ? [] : List<String>.from(json['categories']!.map((x) => x)),
        image: json['image'],
        thumbnail: json['thumbnail'],
        isAvailable: json['is_available'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'city': city,
        'categories': categories == null ? [] : List<dynamic>.from(categories!.map((x) => x)),
        'image': image,
        'thumbnail': thumbnail,
        'is_available': isAvailable,
      };
}
