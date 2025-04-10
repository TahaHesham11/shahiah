import '../auth/change_password_provider_model.dart';

class SendFamilyToggleProviderModel {
  bool? success;
  String? message;
  Data? data;

  SendFamilyToggleProviderModel({this.success, this.message, this.data});

  SendFamilyToggleProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  int? id;
  String? name;
  String? description;
  Region? region;
  Region? city;
  Region? district;
  Location? location;
  List<Categories>? categories;
  String? image;
  List<Gallery>? gallery;
  String? license;
  bool? isAvailable;
  String? status;
  Null currentSubscription;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
      this.name,
      this.description,
      this.region,
      this.city,
      this.district,
      this.location,
      this.categories,
      this.image,
      this.gallery,
      this.license,
      this.isAvailable,
      this.status,
      this.currentSubscription,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    region = json['region'] != null ? Region.fromJson(json['region']) : null;
    city = json['city'] != null ? Region.fromJson(json['city']) : null;
    district = json['district'] != null ? Region.fromJson(json['district']) : null;
    location = json['location'] != null ? Location.fromJson(json['location']) : null;
    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(Categories.fromJson(v));
      });
    }
    image = json['image'];
    if (json['gallery'] != null) {
      gallery = <Gallery>[];
      json['gallery'].forEach((v) {
        gallery!.add(Gallery.fromJson(v));
      });
    }
    license = json['license'];
    isAvailable = json['is_available'];
    status = json['status'];
    currentSubscription = json['current_subscription'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}

class Region {
  int? id;
  String? name;

  Region({this.id, this.name});

  Region.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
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
