class ResetPasswordModelProvider {
  bool? success;
  String? message;

  ResetPasswordModelProvider.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
  }
}
