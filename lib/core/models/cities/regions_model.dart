class RegionsModelData {
  int? id;
  String? name;
  int? countryId;

  RegionsModelData({
    this.id,
    this.name,
    this.countryId,
  });
  RegionsModelData.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toInt();
    name = json['name']?.toString();
    countryId = json['country_id']?.toInt();
  }
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['country_id'] = countryId;
    return data;
  }
}

class RegionsModel {
  bool? success;
  String? message;
  List<RegionsModelData?>? data;

  RegionsModel({
    this.success,
    this.message,
    this.data,
  });
  RegionsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message']?.toString();
    if (json['data'] != null) {
      final v = json['data'];
      final arr0 = <RegionsModelData>[];
      v.forEach((v) {
        arr0.add(RegionsModelData.fromJson(v));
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
