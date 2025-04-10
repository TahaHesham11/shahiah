class GetDistrictProviderModel {
  bool? success;
  String? message;
  List<DistrictData>? data;

  GetDistrictProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <DistrictData>[];
      json['data'].forEach((v) {
        data!.add(DistrictData.fromJson(v));
      });
    }
  }
}

class DistrictData {
  int? id;
  String? name;
  String? city;

  DistrictData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    city = json['city'];
  }
}
