class ChildrenModel {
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

  ChildrenModel({
    this.id,
    this.name,
    this.description,
    this.isActive,
    this.parentId,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.image,
    this.children,
  });

  ChildrenModel.fromJson(Map<String, dynamic> json) {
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
