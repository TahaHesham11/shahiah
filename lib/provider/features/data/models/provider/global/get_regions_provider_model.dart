import '../../../../../../core/models/user_response/login_response.dart';

class GetRegionsProviderModel {
  bool? success;
  String? message;
  List<RegionData>? data;

  GetRegionsProviderModel({this.success, this.message, this.data});

  GetRegionsProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <RegionData>[];
      json['data'].forEach((v) {
        data!.add(RegionData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
