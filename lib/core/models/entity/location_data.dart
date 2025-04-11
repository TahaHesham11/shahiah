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

class Location {
  double? latitude;
  double? longitude;

  Location({this.latitude, this.longitude});

  Location.fromJson(Map<String, dynamic> json) {
    latitude = json['latitude'];
    longitude = json['longitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    return data;
  }
}
