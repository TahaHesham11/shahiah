import 'district.dart';

class CityModel {
  final int? id;
  final String? name;
  final int? regionId;
  final List<District>? districts;

  CityModel({
    this.id,
    this.name,
    this.regionId,
    this.districts,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) => CityModel(
        id: json['id'],
        name: json['name'],
        regionId: json['region_id'],
        districts:
            json['districts'] == null ? [] : List<District>.from(json['districts']!.map((x) => District.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'region_id': regionId,
        'districts': districts == null ? [] : List<dynamic>.from(districts!.map((x) => x.toJson())),
      };
}
