class ProductsResponse {
  final bool? success;
  final String? message;
  final ProductsModel? data;

  ProductsResponse({
    this.success,
    this.message,
    this.data,
  });

  factory ProductsResponse.fromJson(Map<String, dynamic> json) => ProductsResponse(
        success: json['success'],
        message: json['message'],
        data: json['data'] == null ? null : ProductsModel.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data?.toJson(),
      };
}

class ProductsModel {
  final List<ProductsData>? data;

  ProductsModel({this.data});

  factory ProductsModel.fromJson(Map<String, dynamic> json) => ProductsModel(
        data: json['data'] == null ? [] : List<ProductsData>.from(json['data']!.map((x) => ProductsData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'data': data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class ProductsData {
  final int? id;
  final String? name;
  final String? description;
  final String? price;
  final String? category;
  final String? family;
  final int? familyId;
  final String? image;
  final String? thumbnail;
  final int? categoryId;
  final String? createdAt;

  ProductsData({
    this.id,
    this.name,
    this.description,
    this.price,
    this.category,
    this.family,
    this.familyId,
    this.image,
    this.thumbnail,
    this.categoryId,
    this.createdAt,
  });

  factory ProductsData.fromJson(Map<String, dynamic> json) => ProductsData(
        id: json['id'],
        name: json['name'],
        description: json['description'],
        price: json['price'],
        category: json['category'],
        family: json['family'],
        familyId: json['family_id'],
        image: json['image'],
        thumbnail: json['thumbnail'],
        categoryId: json['category_id'],
        createdAt: json['created_at'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'price': price,
        'category': category,
        'family': family,
        'family_id': familyId,
        'image': image,
        'thumbnail': thumbnail,
        'category_id': categoryId,
        'created_at': createdAt,
      };
}
