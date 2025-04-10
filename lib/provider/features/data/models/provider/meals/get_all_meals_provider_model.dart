class GetAllMealsProviderModel {
  bool? success;
  String? message;
  Data? data;

  GetAllMealsProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  List<MealsData>? data;
  Meta? meta;

  Data({this.data, this.meta});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <MealsData>[];
      json['data'].forEach((v) {
        data!.add(MealsData.fromJson(v));
      });
    }
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
}

class MealsData {
  int? id;
  String? name;
  String? image;
  String? category;
  int? categoryId;
  String? description;
  String? price;
  String? createdAt;

  MealsData(
      {this.id, this.name, this.image, this.category, this.categoryId, this.description, this.price, this.createdAt});

  MealsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    category = json['category'];
    categoryId = json['category_id'];
    description = json['description'];
    price = json['price'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['image'] = image;
    data['category'] = category;
    data['category_id'] = categoryId;
    data['description'] = description;
    data['price'] = price;
    data['created_at'] = createdAt;
    return data;
  }
}

class Meta {
  int? currentPage;
  String? firstPageUrl;
  Null prevPageUrl;
  String? lastPageUrl;
  int? lastPage;
  int? perPage;
  int? total;

  Meta(
      {this.currentPage,
      this.firstPageUrl,
      this.prevPageUrl,
      this.lastPageUrl,
      this.lastPage,
      this.perPage,
      this.total});

  Meta.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    firstPageUrl = json['first_page_url'];
    prevPageUrl = json['prev_page_url'];
    lastPageUrl = json['last_page_url'];
    lastPage = json['last_page'];
    perPage = json['per_page'];
    total = json['total'];
  }
}
