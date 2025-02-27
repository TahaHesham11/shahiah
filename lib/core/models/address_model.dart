class AddressModel {
  String name;
  double lat;
  double lng;

  AddressModel({required this.name, required this.lat, required this.lng});

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      AddressModel(name: json['name'], lat: json['lat'], lng: json['lng']);

  Map<String, dynamic> toJson() => {'name': name, 'lat': lat, 'lng': lng};
}
