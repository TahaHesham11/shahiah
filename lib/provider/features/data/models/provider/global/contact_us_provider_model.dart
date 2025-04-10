class SendContactUseProviderModel {
  bool? success;
  String? message;

  SendContactUseProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
  }
}
