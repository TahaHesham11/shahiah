class DeleteOneMealsProviderModel {
  bool? success;
  String? message;

  DeleteOneMealsProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
  }
}
