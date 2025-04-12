import 'provider_data.dart';
import 'user_data.dart';

class LoginResponse {
  final bool? success;
  final String? message;
  final LoginData? data;

  LoginResponse({this.success, this.message, this.data});

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        success: json['success'],
        message: json['message'],
        data: json['data'] == null ? null : LoginData.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {'success': success, 'message': message, 'data': data?.toJson()};
}

class LoginData {
  final String? token;
  final UserData? user;
  final ProviderData? provider;

  LoginData({this.token, this.user, this.provider});

  factory LoginData.fromJson(Map<String, dynamic> json) => LoginData(
        token: json['token'],
        user: json['user'] == null ? null : UserData.fromJson(json['user']),
        provider: json['provider'] == null ? null : ProviderData.fromJson(json['provider']),
      );

  Map<String, dynamic> toJson() => {'token': token, 'user': user?.toJson(), 'provider': provider?.toJson()};
}
