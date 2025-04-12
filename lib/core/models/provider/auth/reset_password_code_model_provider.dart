class ResetPasswordCodeModelProvider {
  bool? success;
  String? message;

  ResetPasswordCodeModelProvider.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
  }
}
