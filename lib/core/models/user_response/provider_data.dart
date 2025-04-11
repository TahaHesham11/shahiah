import '../../../provider/features/data/models/provider/auth/change_password_provider_model.dart';
import '../cities/city_model.dart';
import '../entity/gallery.dart';
import '../entity/location_data.dart';

class ProviderData {
  int? id;
  int? familyId;
  String? fullName;
  String? email;
  String? phone;
  String? emailVerifiedAt;
  bool? isActive;
  String? phoneVerifiedAt;
  Null code;
  Null codeExpiresAt;
  int? codeUsageCount;
  Null rememberToken;
  String? createdAt;
  String? updatedAt;
  FamilyData? family;

  ProviderData(
      {this.id,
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
      this.family});

  ProviderData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    familyId = json['family_id'];
    fullName = json['full_name'];
    email = json['email'];
    phone = json['phone'];
    emailVerifiedAt = json['email_verified_at'];
    isActive = json['is_active'];
    phoneVerifiedAt = json['phone_verified_at'];
    code = json['code'];
    codeExpiresAt = json['code_expires_at'];
    codeUsageCount = json['code_usage_count'];
    rememberToken = json['remember_token'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    family = json['family'] != null ? FamilyData.fromJson(json['family']) : null;
  }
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
  final Null oldStatus;
  final bool? isAvailable;
  final int? views;
  final Null rememberToken;
  final String? createdAt;
  final String? updatedAt;
  final String? image;
  final List<GalleryModel>? gallery;
  final String? license;
  final CityModel? city;
  final List<Categories>? categories;
  final Region? region;

  FamilyData(
      {this.id,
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
      this.region});

  factory FamilyData.fromJson(Map<String, dynamic> json) {
    return FamilyData(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      regionId: json['region_id'],
      cityId: json['city_id'],
      districtId: json['district_id'],
      location: json['location'] != null ? Location.fromJson(json['location']) : null,
      status: json['status'],
      oldStatus: json['old_status'],
      isAvailable: json['is_available'],
      views: json['views'],
      rememberToken: json['remember_token'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      image: json['image'],
      gallery: (json['gallery'] as List?)?.map((e) => GalleryModel.fromJson(e)).toList(),
      license: json['license'],
      city: json['city'] != null ? CityModel.fromJson(json['city']) : null,
      categories: (json['categories'] as List?)?.map((e) => Categories.fromJson(e)).toList(),
      region: json['region'] != null ? Region.fromJson(json['region']) : null,
    );
  }
}
