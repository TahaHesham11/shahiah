// class Categories {
//   int? id;
//   String? name;
//   String? description;
//   bool? isActive;
//   int? parentId;
//   Null deletedAt;
//   String? createdAt;
//   String? updatedAt;
//   String? image;
//   Pivot? pivot;
//   List<Children>? children;
//
//   Categories(
//       {this.id,
//       this.name,
//       this.description,
//       this.isActive,
//       this.parentId,
//       this.deletedAt,
//       this.createdAt,
//       this.updatedAt,
//       this.image,
//       this.pivot,
//       this.children});
//
//   Categories.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//     description = json['description'];
//     isActive = json['is_active'];
//     parentId = json['parent_id'];
//     deletedAt = json['deleted_at'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     image = json['image'];
//     pivot = json['pivot'] != null ? Pivot.fromJson(json['pivot']) : null;
//     if (json['children'] != null) {
//       children = <Children>[];
//       json['children'].forEach((v) {
//         children!.add(Children.fromJson(v));
//       });
//     }
//   }
// }
//
// class Pivot {
//   int? familyId;
//   int? categoryId;
//
//   Pivot({this.familyId, this.categoryId});
//
//   Pivot.fromJson(Map<String, dynamic> json) {
//     familyId = json['family_id'];
//     categoryId = json['category_id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['family_id'] = familyId;
//     data['category_id'] = categoryId;
//     return data;
//   }
// }
//
// class Children {
//   int? id;
//   String? name;
//   String? description;
//   bool? isActive;
//   int? parentId;
//   Null deletedAt;
//   String? createdAt;
//   String? updatedAt;
//   String? image;
//   List<Null>? children;
//
//   Children(
//       {this.id,
//       this.name,
//       this.description,
//       this.isActive,
//       this.parentId,
//       this.deletedAt,
//       this.createdAt,
//       this.updatedAt,
//       this.image,
//       this.children});
//
//   Children.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//     description = json['description'];
//     isActive = json['is_active'];
//     parentId = json['parent_id'];
//     deletedAt = json['deleted_at'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     image = json['image'];
//     // if (json['children'] != null) {
//     //   children = <Null>[];
//     //   json['children'].forEach((v) {
//     //     children!.add(new Null.fromJson(v));
//     //   });
//     // }
//   }
// }
