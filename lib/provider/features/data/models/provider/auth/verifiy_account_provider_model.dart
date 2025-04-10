class ProviderVerifyAccountModel {
  bool? success;
  String? message;
  Data? data;

  ProviderVerifyAccountModel({this.success, this.message, this.data});

  ProviderVerifyAccountModel.fromJson(Map<String, dynamic> json) {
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
  String? token;
  Provider? provider;

  Data({this.token, this.provider});

  Data.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    provider = json['provider'] != null ? Provider.fromJson(json['provider']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['token'] = token;
    if (provider != null) {
      data['provider'] = provider!.toJson();
    }
    return data;
  }
}

class Provider {
  int? id;
  int? familyId;
  String? fullName;
  String? email;
  String? phone;
  String? emailVerifiedAt;
  bool? isActive;
  String? phoneVerifiedAt;
  Null code;
  Null codeExpiresAt;
  int? codeUsageCount;
  Null rememberToken;
  String? createdAt;
  String? updatedAt;
  Null family;

  Provider(
      {this.id,
      this.familyId,
      this.fullName,
      this.email,
      this.phone,
      this.emailVerifiedAt,
      this.isActive,
      this.phoneVerifiedAt,
      this.code,
      this.codeExpiresAt,
      this.codeUsageCount,
      this.rememberToken,
      this.createdAt,
      this.updatedAt,
      this.family});

  Provider.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    familyId = json['family_id'];
    fullName = json['full_name'];
    email = json['email'];
    phone = json['phone'];
    emailVerifiedAt = json['email_verified_at'];
    isActive = json['is_active'];
    phoneVerifiedAt = json['phone_verified_at'];
    code = json['code'];
    codeExpiresAt = json['code_expires_at'];
    codeUsageCount = json['code_usage_count'];
    rememberToken = json['remember_token'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    family = json['family'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['family_id'] = familyId;
    data['full_name'] = fullName;
    data['email'] = email;
    data['phone'] = phone;
    data['email_verified_at'] = emailVerifiedAt;
    data['is_active'] = isActive;
    data['phone_verified_at'] = phoneVerifiedAt;
    data['code'] = code;
    data['code_expires_at'] = codeExpiresAt;
    data['code_usage_count'] = codeUsageCount;
    data['remember_token'] = rememberToken;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['family'] = family;
    return data;
  }
}
