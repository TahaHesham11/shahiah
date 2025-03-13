class CitiesModelData {
  int? id;
  String? name;
  int? regionId;

  CitiesModelData({
    this.id,
    this.name,
    this.regionId,
  });
  CitiesModelData.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toInt();
    name = json['name']?.toString();
    regionId = json['region_id']?.toInt();
  }
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['region_id'] = regionId;
    return data;
  }
}

class CitiesModel {
  bool? success;
  String? message;
  List<CitiesModelData?>? data;

  CitiesModel({
    this.success,
    this.message,
    this.data,
  });
  CitiesModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message']?.toString();
    if (json['data'] != null) {
      final v = json['data'];
      final arr0 = <CitiesModelData>[];
      v.forEach((v) {
        arr0.add(CitiesModelData.fromJson(v));
      });
      data = arr0;
    }
  }
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      final v = this.data;
      final arr0 = [];
      for (var v in v!) {
        arr0.add(v!.toJson());
      }
      data['data'] = arr0;
    }
    return data;
  }
}
