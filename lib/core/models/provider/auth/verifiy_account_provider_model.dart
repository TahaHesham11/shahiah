import '../../user_response/provider_data.dart';

class ProviderVerifyAccountModel {
  bool? success;
  String? message;
  Data? data;

  ProviderVerifyAccountModel({this.success, this.message, this.data});

  ProviderVerifyAccountModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? token;
  ProviderData? provider;

  Data({this.token, this.provider});

  Data.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    provider = json['provider'] != null ? ProviderData.fromJson(json['provider']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['token'] = token;
    if (provider != null) {
      data['provider'] = provider!.toJson();
    }
    return data;
  }
}
