class District {
  final int? id;
  final String? name;
  final int? cityId;

  District({
    this.id,
    this.name,
    this.cityId,
  });

  factory District.fromJson(Map<String, dynamic> json) => District(
        id: json['id'],
        name: json['name'],
        cityId: json['city_id'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'city_id': cityId,
      };
}
