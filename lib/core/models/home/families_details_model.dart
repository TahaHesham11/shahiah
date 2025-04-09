import 'families_model.dart';

class FamiliesDetailsResponse {
  final bool? success;
  final String? message;
  final FamiliesDetailsData? data;

  FamiliesDetailsResponse({
    this.success,
    this.message,
    this.data,
  });

  factory FamiliesDetailsResponse.fromJson(Map<String, dynamic> json) => FamiliesDetailsResponse(
        success: json['success'],
        message: json['message'],
        data: json['data'] == null ? null : FamiliesDetailsData.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data?.toJson(),
      };
}

class FamiliesDetailsData {
  final int? id;
  final int? chatId;
  final String? name;
  final String? description;
  final String? city;
  final String? district;
  final Location? location;
  final List<Category>? categories;
  final String? image;
  final String? thumbnail;
  final List<Gallery>? gallery;
  final bool? isAvailable, isFavorite;

  FamiliesDetailsData({
    this.id,
    this.chatId,
    this.name,
    this.description,
    this.city,
    this.district,
    this.location,
    this.categories,
    this.image,
    this.thumbnail,
    this.gallery,
    this.isAvailable,
    this.isFavorite,
  });

  factory FamiliesDetailsData.fromJson(Map<String, dynamic> json) => FamiliesDetailsData(
        id: json['id'],
        chatId: json['chat_id'],
        name: json['name'],
        description: json['description'],
        city: json['city'],
        district: json['district'],
        location: json['location'] == null ? null : Location.fromJson(json['location']),
        categories:
            json['categories'] == null ? [] : List<Category>.from(json['categories']!.map((x) => Category.fromJson(x))),
        image: json['image'],
        thumbnail: json['thumbnail'],
        gallery: json['gallery'] == null ? [] : List<Gallery>.from(json['gallery']!.map((x) => Gallery.fromJson(x))),
        isAvailable: json['is_available'],
        isFavorite: json['is_favorite'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'chat_id': chatId,
        'name': name,
        'description': description,
        'city': city,
        'district': district,
        'location': location?.toJson(),
        'categories': categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        'image': image,
        'thumbnail': thumbnail,
        'gallery': gallery == null ? [] : List<dynamic>.from(gallery!.map((x) => x.toJson())),
        'is_available': isAvailable,
        'is_favorite': isFavorite,
      };
}

class Category {
  final int? id;
  final String? name;
  final List<Meal>? meals;

  Category({
    this.id,
    this.name,
    this.meals,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json['id'],
        name: json['name'],
        meals: json['meals'] == null ? [] : List<Meal>.from(json['meals']!.map((x) => Meal.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'meals': meals == null ? [] : List<dynamic>.from(meals!.map((x) => x.toJson())),
      };
}

class Meal {
  final String? name;
  final String? description;
  final String? price;
  final String? image;
  final String? thumbnail;

  Meal({
    this.name,
    this.description,
    this.price,
    this.image,
    this.thumbnail,
  });

  factory Meal.fromJson(Map<String, dynamic> json) => Meal(
        name: json['name'],
        description: json['description'],
        price: json['price'],
        image: json['image'],
        thumbnail: json['thumbnail'],
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'description': description,
        'price': price,
        'image': image,
        'thumbnail': thumbnail,
      };
}

class Gallery {
  final int? id;
  final String? url;
  final String? thumbnail;

  Gallery({
    this.id,
    this.url,
    this.thumbnail,
  });

  factory Gallery.fromJson(Map<String, dynamic> json) => Gallery(
        id: json['id'],
        url: json['url'],
        thumbnail: json['thumbnail'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'url': url,
        'thumbnail': thumbnail,
      };
}
