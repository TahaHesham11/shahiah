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
  bool? isNotifiable;
  final FamilyData? family;

  ProviderData({
    this.isNotifiable,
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
        isNotifiable: json['is_notifiable'],
        family:
            json['family'] == null ? null : FamilyData.fromJson(json['family']),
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
        'is_notifiable': isNotifiable,
      };
}

class FamilyData {
  final int? id;
  final String? name;
  final String? description;
  final int? regionId;
  final int? cityId;
  final int? districtId;
  final LocationModel? location;
  final String? status;
  final dynamic oldStatus;
  bool? isAvailable;
  final int? views;
  final dynamic rememberToken;
  final String? createdAt;
  final String? updatedAt;
  final String? image;
  final List<GalleryModel>? gallery;
  final String? license;
  final CityModel? city;
  final List<CategoryDataModel>? categories;
  final CityModel? region;
  final CityModel? district;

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
    this.district,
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
        location: json['location'] == null
            ? null
            : LocationModel.fromJson(json['location']),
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
            : List<GalleryModel>.from(
                json['gallery']!.map((x) => GalleryModel.fromJson(x))),
        license: json['license'],
        city: json['city'] == null ? null : CityModel.fromJson(json['city']),
        categories: json['categories'] == null
            ? []
            : List<CategoryDataModel>.from(
                json['categories']!.map((x) => CategoryDataModel.fromJson(x))),
        region:
            json['region'] == null ? null : CityModel.fromJson(json['region']),
        district: json['district'] == null
            ? null
            : CityModel.fromJson(json['district']),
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
        'gallery': gallery == null
            ? []
            : List<dynamic>.from(gallery!.map((x) => x.toJson())),
        'license': license,
        'city': city?.toJson(),
        'categories': categories == null
            ? []
            : List<dynamic>.from(categories!.map((x) => x.toJson())),
        'region': region?.toJson(),
        'district': district?.toJson(),
      };
}
