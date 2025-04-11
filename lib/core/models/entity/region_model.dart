class RegionModel {
  final int? id;
  final String? name;
  final int? countryId;
  final String? createdAt;
  final String? updatedAt;
  final String? image;

  RegionModel({this.id, this.name, this.countryId, this.createdAt, this.updatedAt, this.image});

  factory RegionModel.fromJson(Map<String, dynamic> json) {
    return RegionModel(
      id: json['id'],
      name: json['name'],
      countryId: json['country_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'country_id': countryId,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'image': image,
    };
  }
}
