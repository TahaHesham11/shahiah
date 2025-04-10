class GetSettingProviderModel {
  bool? success;
  String? message;
  List<Data>? data;

  GetSettingProviderModel({this.success, this.message, this.data});

  GetSettingProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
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

class Data {
  int? id;
  String? key;
  String? page;
  String? type;
  String? image;
  String? value;

  Data({this.id, this.key, this.page, this.type, this.image, this.value});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    key = json['key'];
    page = json['page'];
    type = json['type'];
    image = json['image'];

    // التعامل مع قيمة 'value' بشكل صحيح
    if (json['value'] is String) {
      value = json['value'] as String?;
    } else if (json['value'] is List) {
      value =
          (json['value'] as List).join(', '); // تحويل القائمة إلى سلسلة نصية
    } else {
      value = null; // أو أي قيمة افتراضية أخرى
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['key'] = key;
    data['page'] = page;
    data['type'] = type;
    data['image'] = image;
    data['value'] = value;
    return data;
  }
}
