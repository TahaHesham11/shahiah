class CountriesModelData {
  int? id;
  String? iso;
  String? name;
  String? iso3;
  int? numCode;
  int? phoneCode;

  CountriesModelData({
    this.id,
    this.iso,
    this.name,
    this.iso3,
    this.numCode,
    this.phoneCode,
  });
  CountriesModelData.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toInt();
    iso = json['iso']?.toString();
    name = json['name']?.toString();
    iso3 = json['iso3']?.toString();
    numCode = json['numcode']?.toInt();
    phoneCode = json['phonecode']?.toInt();
  }
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['iso'] = iso;
    data['name'] = name;
    data['iso3'] = iso3;
    data['numcode'] = numCode;
    data['phonecode'] = phoneCode;
    return data;
  }
}

class CountriesModel {
  bool? success;
  String? message;
  List<CountriesModelData?>? data;

  CountriesModel({
    this.success,
    this.message,
    this.data,
  });
  CountriesModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message']?.toString();
    if (json['data'] != null) {
      final v = json['data'];
      final arr0 = <CountriesModelData>[];
      v.forEach((v) {
        arr0.add(CountriesModelData.fromJson(v));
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
