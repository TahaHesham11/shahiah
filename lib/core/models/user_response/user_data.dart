import '../entity/location_data.dart';

class UserData {
  final int? id;
  final String? fullName;
  final String? phone;
  final String? email;
  final String? gender;
  final String? region;
  final String? city;
  final String? district;
  final RegionData? cityData;
  final RegionData? regionData;
  final RegionData? districtData;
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
        cityData: json['city_data'] == null ? null : RegionData.fromJson(json['city_data']),
        regionData: json['region_data'] == null ? null : RegionData.fromJson(json['region_data']),
        districtData: json['district_data'] == null ? null : RegionData.fromJson(json['district_data']),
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
