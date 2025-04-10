import '../../../../../../core/models/user_response/login_response.dart';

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
