class RegisterProviderModel {
  bool? success;
  String? message;
  Data? data;

  RegisterProviderModel({this.success, this.message, this.data});

  RegisterProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? fullName;
  String? phone;
  String? email;
  int? familyId;
  String? updatedAt;
  String? createdAt;
  int? id;
  int? code;
  String? codeExpiresAt;
  int? codeUsageCount;

  Data(
      {this.fullName,
      this.phone,
      this.email,
      this.familyId,
      this.updatedAt,
      this.createdAt,
      this.id,
      this.code,
      this.codeExpiresAt,
      this.codeUsageCount});

  Data.fromJson(Map<String, dynamic> json) {
    fullName = json['full_name'];
    phone = json['phone'];
    email = json['email'];
    familyId = json['family_id'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
    code = json['code'];
    codeExpiresAt = json['code_expires_at'];
    codeUsageCount = json['code_usage_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['full_name'] = fullName;
    data['phone'] = phone;
    data['email'] = email;
    data['family_id'] = familyId;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    data['code'] = code;
    data['code_expires_at'] = codeExpiresAt;
    data['code_usage_count'] = codeUsageCount;
    return data;
  }
}
