class ProviderLoginModel {
  bool? success;
  String? message;
  Data? data;

  ProviderLoginModel({this.success, this.message, this.data});

  ProviderLoginModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  String? token;
  Provider? provider;

  Data({this.token, this.provider});

  Data.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    provider = json['provider'] != null ? Provider.fromJson(json['provider']) : null;
  }
}

class Provider {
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
  Family? family;

  Provider(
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

  Provider.fromJson(Map<String, dynamic> json) {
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
    family = json['family'] != null ? Family.fromJson(json['family']) : null;
  }
}

class Family {
  int? id;
  String? name;
  String? description;
  int? regionId;
  int? cityId;
  int? districtId;
  Location? location;
  String? status;
  Null oldStatus;
  bool? isAvailable;
  int? views;
  Null rememberToken;
  String? createdAt;
  String? updatedAt;
  String? image;
  List<Gallery>? gallery;
  String? license;
  City? city;
  List<Categories>? categories;
  Region? region;

  Family(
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

  Family.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    regionId = json['region_id'];
    cityId = json['city_id'];
    districtId = json['district_id'];
    location = json['location'] != null ? Location.fromJson(json['location']) : null;
    status = json['status'];
    oldStatus = json['old_status'];
    isAvailable = json['is_available'];
    views = json['views'];
    rememberToken = json['remember_token'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    image = json['image'];
    if (json['gallery'] != null) {
      gallery = <Gallery>[];
      json['gallery'].forEach((v) {
        gallery!.add(Gallery.fromJson(v));
      });
    }
    license = json['license'];
    city = json['city'] != null ? City.fromJson(json['city']) : null;
    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(Categories.fromJson(v));
      });
    }
    region = json['region'] != null ? Region.fromJson(json['region']) : null;
  }
}

class Location {
  double? latitude;
  double? longitude;

  Location({this.latitude, this.longitude});

  Location.fromJson(Map<String, dynamic> json) {
    latitude = json['latitude'];
    longitude = json['longitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    return data;
  }
}

class Gallery {
  int? id;
  String? url;
  String? thumbnail;

  Gallery({this.id, this.url, this.thumbnail});

  Gallery.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    url = json['url'];
    thumbnail = json['thumbnail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['url'] = url;
    data['thumbnail'] = thumbnail;
    return data;
  }
}

class City {
  int? id;
  String? name;
  int? regionId;
  String? createdAt;
  String? updatedAt;

  City({this.id, this.name, this.regionId, this.createdAt, this.updatedAt});

  City.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    regionId = json['region_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['region_id'] = regionId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class Categories {
  int? id;
  String? name;
  String? description;
  bool? isActive;
  int? parentId;
  Null deletedAt;
  String? createdAt;
  String? updatedAt;
  String? image;
  Pivot? pivot;
  List<Children>? children;

  Categories(
      {this.id,
      this.name,
      this.description,
      this.isActive,
      this.parentId,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.image,
      this.pivot,
      this.children});

  Categories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    isActive = json['is_active'];
    parentId = json['parent_id'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    image = json['image'];
    pivot = json['pivot'] != null ? Pivot.fromJson(json['pivot']) : null;
    if (json['children'] != null) {
      children = <Children>[];
      json['children'].forEach((v) {
        children!.add(Children.fromJson(v));
      });
    }
  }
}

class Pivot {
  int? familyId;
  int? categoryId;

  Pivot({this.familyId, this.categoryId});

  Pivot.fromJson(Map<String, dynamic> json) {
    familyId = json['family_id'];
    categoryId = json['category_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['family_id'] = familyId;
    data['category_id'] = categoryId;
    return data;
  }
}

class Children {
  int? id;
  String? name;
  String? description;
  bool? isActive;
  int? parentId;
  Null deletedAt;
  String? createdAt;
  String? updatedAt;
  String? image;
  List<Null>? children;

  Children(
      {this.id,
      this.name,
      this.description,
      this.isActive,
      this.parentId,
      this.deletedAt,
      this.createdAt,
      this.updatedAt,
      this.image,
      this.children});

  Children.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    isActive = json['is_active'];
    parentId = json['parent_id'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    image = json['image'];
    // if (json['children'] != null) {
    //   children = <Null>[];
    //   json['children'].forEach((v) {
    //     children!.add(new Null.fromJson(v));
    //   });
    // }
  }
}

class Region {
  int? id;
  String? name;
  int? countryId;
  String? createdAt;
  String? updatedAt;
  String? image;

  Region({this.id, this.name, this.countryId, this.createdAt, this.updatedAt, this.image});

  Region.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    countryId = json['country_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    image = json['image'];
  }
}
