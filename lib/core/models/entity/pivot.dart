class PivotModel {
  final int? familyId, categoryId;

  PivotModel({this.familyId, this.categoryId});

  factory PivotModel.fromJson(Map<String, dynamic> json) =>
      PivotModel(familyId: json['family_id'], categoryId: json['category_id']);

  Map<String, dynamic> toJson() => {'family_id': familyId, 'category_id': categoryId};
}
