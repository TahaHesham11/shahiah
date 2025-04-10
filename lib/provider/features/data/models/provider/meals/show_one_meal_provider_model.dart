class ShowOneMealsProviderModel {
  bool? success;
  String? message;
  Data? data;

  ShowOneMealsProviderModel({this.success, this.message, this.data});

  ShowOneMealsProviderModel.fromJson(Map<String, dynamic> json) {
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
  String? name;
  String? image;
  String? category;
  int? categoryId;
  String? description;
  String? price;
  String? createdAt;

  Data(
      {this.id,
      this.name,
      this.image,
      this.category,
      this.categoryId,
      this.description,
      this.price,
      this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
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
