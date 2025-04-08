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
  final int? id;
  final String? fullName;
  final String? phone;
  final String? email;
  final String? gender;
  final String? region;
  final String? city;
  final String? district;
  final CityData? cityData;
  final RegionData? regionData;
  final DistrictData? districtData;
  final DateTime? createdAt;

  UserData({
    this.id,
    this.fullName,
    this.phone,
    this.email,
    this.gender,
    this.region,
    this.city,
    this.district,
    this.cityData,
    this.regionData,
    this.districtData,
    this.createdAt,
  });

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
        id: json['id'],
        fullName: json['full_name'],
        phone: json['phone'],
        email: json['email'],
        gender: json['gender'],
        region: json['region'],
        city: json['city'],
        district: json['district'],
        cityData: json['city_data'] == null ? null : CityData.fromJson(json['city_data']),
        regionData: json['region_data'] == null ? null : RegionData.fromJson(json['region_data']),
        districtData: json['district_data'] == null ? null : DistrictData.fromJson(json['district_data']),
        createdAt: json['created_at'] == null ? null : DateTime.parse(json['created_at']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'full_name': fullName,
        'phone': phone,
        'email': email,
        'gender': gender,
        'region': region,
        'city': city,
        'district': district,
        'city_data': cityData?.toJson(),
        'region_data': regionData?.toJson(),
        'district_data': districtData?.toJson(),
        'created_at': createdAt?.toIso8601String(),
      };
}

class CityData {
  final String? name, region;
  final int? id;

  CityData({this.id, this.name, this.region});

  factory CityData.fromJson(Map<String, dynamic> json) =>
      CityData(id: json['id'], name: json['name'], region: json['region']);

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'region': region};
}

class DistrictData {
  final String? name, city;
  final int? id;

  DistrictData({this.id, this.name, this.city});

  factory DistrictData.fromJson(Map<String, dynamic> json) =>
      DistrictData(id: json['id'], name: json['name'], city: json['city']);

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'city': city};
}

class RegionData {
  final String? name, image;
  final int? id;

  RegionData({this.id, this.name, this.image});

  factory RegionData.fromJson(Map<String, dynamic> json) =>
      RegionData(id: json['id'], name: json['name'], image: json['image']);

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'image': image};
}
