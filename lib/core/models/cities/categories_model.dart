import '../entity/children.dart';
import '../entity/pivot.dart';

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
  PivotModel? pivot;
  List<ChildrenModel>? children;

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
    pivot = json['pivot'] != null ? PivotModel.fromJson(json['pivot']) : null;
    if (json['children'] != null) {
      children = <ChildrenModel>[];
      json['children'].forEach((v) {
        children!.add(ChildrenModel.fromJson(v));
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
