class GetCityProviderModel {
  bool? success;
  String? message;
  List<CityData>? data;

  GetCityProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CityData>[];
      json['data'].forEach((v) {
        data!.add(CityData.fromJson(v));
      });
    }
  }
}

class CityData {
  int? id;
  String? name;
  String? region;

  CityData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    region = json['region'];
  }
}
