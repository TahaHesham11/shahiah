import '../cities/city_model.dart';

class CategoryProviderModel {
  bool? success;
  String? message;
  List<CityModel>? data;

  CategoryProviderModel({this.success, this.message, this.data});

  factory CategoryProviderModel.fromJson(Map<String, dynamic> json) {
    return CategoryProviderModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] == null
          ? []
          : List<CityModel>.from(
              json['data']!.map((x) => CityModel.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

// class Data {
//   int? id;
//   String? name;
//
//   Data({this.id, this.name});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['name'] = name;
//     return data;
//   }
// }
