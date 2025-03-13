class FamiliesResponse {
  final bool? success;
  final String? message;
  final FamiliesModel? data;

  FamiliesResponse({
    this.success,
    this.message,
    this.data,
  });

  factory FamiliesResponse.fromJson(Map<String, dynamic> json) => FamiliesResponse(
        success: json['success'],
        message: json['message'],
        data: json['data'] == null ? null : FamiliesModel.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data?.toJson(),
      };
}

class FamiliesModel {
  final List<FamiliesData>? data;

  FamiliesModel({this.data});

  factory FamiliesModel.fromJson(Map<String, dynamic> json) => FamiliesModel(
        data: json['data'] == null ? [] : List<FamiliesData>.from(json['data']!.map((x) => FamiliesData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'data': data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class FamiliesData {
  final int? id;
  final String? name;
  final String? city;
  final Location? location;
  final List<String>? categories;
  final String? image;
  final String? thumbnail;
  final bool? isAvailable;

  FamiliesData({
    this.id,
    this.name,
    this.city,
    this.location,
    this.categories,
    this.image,
    this.thumbnail,
    this.isAvailable,
  });

  factory FamiliesData.fromJson(Map<String, dynamic> json) => FamiliesData(
        id: json['id'],
        name: json['name'],
        city: json['city'],
        location: json['location'] == null ? null : Location.fromJson(json['location']),
        categories: json['categories'] == null ? [] : List<String>.from(json['categories']!.map((x) => x)),
        image: json['image'],
        thumbnail: json['thumbnail'],
        isAvailable: json['is_available'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'city': city,
        'location': location?.toJson(),
        'categories': categories == null ? [] : List<dynamic>.from(categories!.map((x) => x)),
        'image': image,
        'thumbnail': thumbnail,
        'is_available': isAvailable,
      };
}

class Location {
  final double? latitude;
  final double? longitude;

  Location({
    this.latitude,
    this.longitude,
  });

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        latitude: json['latitude']?.toDouble(),
        longitude: json['longitude']?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'latitude': latitude,
        'longitude': longitude,
      };
}
