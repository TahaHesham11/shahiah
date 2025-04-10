class ChangePasswordProviderModel {
  bool? success;
  String? message;
  Data? data;

  ChangePasswordProviderModel({this.success, this.message, this.data});

  ChangePasswordProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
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

  Data(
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

  Data.fromJson(Map<String, dynamic> json) {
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['family_id'] = familyId;
    data['full_name'] = fullName;
    data['email'] = email;
    data['phone'] = phone;
    data['email_verified_at'] = emailVerifiedAt;
    data['is_active'] = isActive;
    data['phone_verified_at'] = phoneVerifiedAt;
    data['code'] = code;
    data['code_expires_at'] = codeExpiresAt;
    data['code_usage_count'] = codeUsageCount;
    data['remember_token'] = rememberToken;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (family != null) {
      data['family'] = family!.toJson();
    }
    return data;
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    data['region_id'] = regionId;
    data['city_id'] = cityId;
    data['district_id'] = districtId;
    if (location != null) {
      data['location'] = location!.toJson();
    }
    data['status'] = status;
    data['old_status'] = oldStatus;
    data['is_available'] = isAvailable;
    data['views'] = views;
    data['remember_token'] = rememberToken;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['image'] = image;
    if (gallery != null) {
      data['gallery'] = gallery!.map((v) => v.toJson()).toList();
    }
    data['license'] = license;
    if (city != null) {
      data['city'] = city!.toJson();
    }
    if (categories != null) {
      data['categories'] = categories!.map((v) => v.toJson()).toList();
    }
    if (region != null) {
      data['region'] = region!.toJson();
    }
    return data;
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    data['is_active'] = isActive;
    data['parent_id'] = parentId;
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['image'] = image;
    if (pivot != null) {
      data['pivot'] = pivot!.toJson();
    }
    if (children != null) {
      data['children'] = children!.map((v) => v.toJson()).toList();
    }
    return data;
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    data['is_active'] = isActive;
    data['parent_id'] = parentId;
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    // data['image'] = this.image;
    // if (this.children != null) {
    //   data['children'] = this.children!.map((v) => v.toJson()).toList();
    // }
    return data;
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['country_id'] = countryId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['image'] = image;
    return data;
  }
}
