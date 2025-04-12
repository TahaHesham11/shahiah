import 'children.dart';
import 'pivot.dart';

class CategoryDataModel {
  final int? id;
  final String? name;
  final String? description;
  final bool? isActive;
  final dynamic parentId;
  final dynamic deletedAt;
  final String? createdAt;
  final String? updatedAt;
  final String? image;
  final PivotModel? pivot;
  final List<ChildrenModel>? children;

  CategoryDataModel({
    this.id,
    this.name,
    this.description,
    this.isActive,
    this.parentId,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.image,
    this.pivot,
    this.children,
  });

  factory CategoryDataModel.fromJson(Map<String, dynamic> json) => CategoryDataModel(
        id: json['id'],
        name: json['name'],
        description: json['description'],
        isActive: json['is_active'],
        parentId: json['parent_id'],
        deletedAt: json['deleted_at'],
        createdAt: json['created_at'],
        updatedAt: json['updated_at'],
        image: json['image'],
        pivot: json['pivot'] == null ? null : PivotModel.fromJson(json['pivot']),
        children: json['children'] == null
            ? []
            : List<ChildrenModel>.from(json['children'].map((x) => ChildrenModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'is_active': isActive,
        'parent_id': parentId,
        'deleted_at': deletedAt,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'image': image,
        'pivot': pivot?.toJson(),
        'children': children == null ? [] : List<dynamic>.from(children!.map((x) => x)),
      };
}
