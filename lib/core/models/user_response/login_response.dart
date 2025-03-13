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

  LoginData({this.token, this.user});

  factory LoginData.fromJson(Map<String, dynamic> json) => LoginData(
        token: json['token'],
        user: json['user'] == null ? null : UserData.fromJson(json['user']),
      );

  Map<String, dynamic> toJson() => {'token': token, 'user': user?.toJson()};
}

class UserData {
  final String? fullName;
  final String? email;
  final String? phone;
  final String? gender;
  final int? districtId;
  final int? cityId;
  final int? regionId;
  final String? phoneVerifiedAt;
  final String? emailVerifiedAt;
  final String? updatedAt;
  final String? createdAt;
  final int? id;

  UserData({
    this.fullName,
    this.email,
    this.phone,
    this.gender,
    this.districtId,
    this.cityId,
    this.regionId,
    this.phoneVerifiedAt,
    this.emailVerifiedAt,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
        fullName: json['full_name'],
        email: json['email'],
        phone: json['phone'],
        gender: json['gender'],
        districtId: json['district_id'],
        cityId: json['city_id'],
        regionId: json['region_id'],
        phoneVerifiedAt: json['phone_verified_at'],
        emailVerifiedAt: json['email_verified_at'],
        updatedAt: json['updated_at'],
        createdAt: json['created_at'],
        id: json['id'],
      );

  Map<String, dynamic> toJson() => {
        'full_name': fullName,
        'email': email,
        'phone': phone,
        'gender': gender,
        'district_id': districtId,
        'city_id': cityId,
        'region_id': regionId,
        'phone_verified_at': phoneVerifiedAt,
        'email_verified_at': emailVerifiedAt,
        'updated_at': updatedAt,
        'created_at': createdAt,
        'id': id,
      };
}
