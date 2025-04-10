import '../../../../../../core/models/user_response/login_response.dart';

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
