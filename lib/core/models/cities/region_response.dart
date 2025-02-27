import 'city_model.dart';

class RegionResponse {
  final int? status;
  final String? message;
  final List<RegionData>? data;

  RegionResponse({this.status, this.message, this.data});

  factory RegionResponse.fromJson(Map<String, dynamic> json) => RegionResponse(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null ? [] : List<RegionData>.from(json['data']!.map((x) => RegionData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class RegionData {
  final int? id;
  final String? name;
  final int? countryId;
  final List<CityModel>? cities;

  RegionData({
    this.id,
    this.name,
    this.countryId,
    this.cities,
  });

  factory RegionData.fromJson(Map<String, dynamic> json) => RegionData(
        id: json['id'],
        name: json['name'],
        countryId: json['country_id'],
        cities: json['cities'] == null ? [] : List<CityModel>.from(json['cities']!.map((x) => CityModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'country_id': countryId,
        'cities': cities == null ? [] : List<dynamic>.from(cities!.map((x) => x.toJson())),
      };
}
