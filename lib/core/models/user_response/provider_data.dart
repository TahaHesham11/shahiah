import '../../../provider/features/data/models/provider/auth/change_password_provider_model.dart';
import '../cities/city_model.dart';
import '../entity/category_data_model.dart';
import '../entity/gallery.dart';
import '../entity/location_data.dart';

class ProviderData {
  final int? id;
  final int? familyId;
  final String? fullName;
  final String? email;
  final String? phone;
  final String? emailVerifiedAt;
  final bool? isActive;
  final String? phoneVerifiedAt;
  final dynamic code;
  final dynamic codeExpiresAt;
  final int? codeUsageCount;
  final dynamic rememberToken;
  final String? createdAt;
  final String? updatedAt;
  final Family? family;

  ProviderData({
    this.id,
    this.familyId,
    this.fullName,
    this.email,
    this.phone,
    this.emailVerifiedAt,
    this.isActive,
    this.phoneVerifiedAt,
    this.code,
    this.codeExpiresAt,
    this.codeUsageCount,
    this.rememberToken,
    this.createdAt,
    this.updatedAt,
    this.family,
  });

  factory ProviderData.fromJson(Map<String, dynamic> json) => ProviderData(
        id: json['id'],
        familyId: json['family_id'],
        fullName: json['full_name'],
        email: json['email'],
        phone: json['phone'],
        emailVerifiedAt: json['email_verified_at'],
        isActive: json['is_active'],
        phoneVerifiedAt: json['phone_verified_at'],
        code: json['code'],
        codeExpiresAt: json['code_expires_at'],
        codeUsageCount: json['code_usage_count'],
        rememberToken: json['remember_token'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
        family: json['family'] == null ? null : Family.fromJson(json['family']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'family_id': familyId,
        'full_name': fullName,
        'email': email,
        'phone': phone,
        'email_verified_at': emailVerifiedAt,
        'is_active': isActive,
        'phone_verified_at': phoneVerifiedAt,
        'code': code,
        'code_expires_at': codeExpiresAt,
        'code_usage_count': codeUsageCount,
        'remember_token': rememberToken,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'family': family?.toJson(),
      };
}

class FamilyData {
  final int? id;
  final String? name;
  final String? description;
  final int? regionId;
  final int? cityId;
  final int? districtId;
  final Location? location;
  final String? status;
  final dynamic oldStatus;
  final bool? isAvailable;
  final int? views;
  final dynamic rememberToken;
  final String? createdAt;
  final String? updatedAt;
  final String? image;
  final List<GalleryModel>? gallery;
  final String? license;
  final CityModel? city;
  final List<CategoryDataModel>? categories;
  final Region? region;

  FamilyData({
    this.id,
    this.name,
    this.description,
    this.regionId,
    this.cityId,
    this.districtId,
    this.location,
    this.status,
    this.oldStatus,
    this.isAvailable,
    this.views,
    this.rememberToken,
    this.createdAt,
    this.updatedAt,
    this.image,
    this.gallery,
    this.license,
    this.city,
    this.categories,
    this.region,
  });

  factory FamilyData.fromJson(Map<String, dynamic> json) => FamilyData(
        id: json['id'],
        name: json['name'],
        description: json['description'],
        regionId: json['region_id'],
        cityId: json['city_id'],
        districtId: json['district_id'],
        location: json['location'] == null ? null : Location.fromJson(json['location']),
        status: json['status'],
        oldStatus: json['old_status'],
        isAvailable: json['is_available'],
        views: json['views'],
        rememberToken: json['remember_token'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
        image: json['image'],
        gallery: json['gallery'] == null
            ? []
            : List<GalleryModel>.from(json['gallery']!.map((x) => GalleryModel.fromJson(x))),
        license: json['license'],
        city: json['city'] == null ? null : CityModel.fromJson(json['city']),
        categories: json['categories'] == null
            ? []
            : List<CategoryDataModel>.from(json['categories']!.map((x) => CategoryDataModel.fromJson(x))),
        region: json['region'] == null ? null : Region.fromJson(json['region']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'region_id': regionId,
        'city_id': cityId,
        'district_id': districtId,
        'location': location?.toJson(),
        'status': status,
        'old_status': oldStatus,
        'is_available': isAvailable,
        'views': views,
        'remember_token': rememberToken,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'image': image,
        'gallery': gallery == null ? [] : List<dynamic>.from(gallery!.map((x) => x.toJson())),
        'license': license,
        'city': city?.toJson(),
        'categories': categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
        'region': region?.toJson(),
      };
}

//
// class City {
//   final int? id;
//   final String? name;
//   final int? regionId;
//   final String? createdAt;
//   final String? updatedAt;
//
//   City({
//     this.id,
//     this.name,
//     this.regionId,
//     this.createdAt,
//     this.updatedAt,
//   });
//
//   factory City.fromJson(Map<String, dynamic> json) => City(
//         id: json['id'],
//         name: json['name'],
//         regionId: json['region_id'],
//         createdAt: json['created_at'],
//         updatedAt: json['updated_at'],
//       );
//
//   Map<String, dynamic> toJson() => {
//         'id': id,
//         'name': name,
//         'region_id': regionId,
//         'created_at': createdAt,
//         'updated_at': updatedAt,
//       };
// }
//
// class Gallery {
//   final int? id;
//   final String? url;
//   final String? thumbnail;
//
//   Gallery({
//     this.id,
//     this.url,
//     this.thumbnail,
//   });
//
//   factory Gallery.fromJson(Map<String, dynamic> json) => Gallery(
//         id: json['id'],
//         url: json['url'],
//         thumbnail: json['thumbnail'],
//       );
//
//   Map<String, dynamic> toJson() => {
//         'id': id,
//         'url': url,
//         'thumbnail': thumbnail,
//       };
// }
//
// class Location {
//   final double? latitude;
//   final double? longitude;
//
//   Location({
//     this.latitude,
//     this.longitude,
//   });
//
//   factory Location.fromJson(Map<String, dynamic> json) => Location(
//         latitude: json['latitude']?.toDouble(),
//         longitude: json['longitude']?.toDouble(),
//       );
//
//   Map<String, dynamic> toJson() => {
//         'latitude': latitude,
//         'longitude': longitude,
//       };
// }
//
// class Region {
//   final int? id;
//   final String? name;
//   final int? countryId;
//   final String? createdAt;
//   final String? updatedAt;
//   final String? image;
//
//   Region({
//     this.id,
//     this.name,
//     this.countryId,
//     this.createdAt,
//     this.updatedAt,
//     this.image,
//   });
//
//   factory Region.fromJson(Map<String, dynamic> json) => Region(
//         id: json['id'],
//         name: json['name'],
//         countryId: json['country_id'],
//         createdAt: json['created_at'],
//         updatedAt: json['updated_at'],
//         image: json['image'],
//       );
//
//   Map<String, dynamic> toJson() => {
//         'id': id,
//         'name': name,
//         'country_id': countryId,
//         'created_at': createdAt,
//         'updated_at': updatedAt,
//         'image': image,
//       };
// }
