import '../../../../../core/helpers/translation/all_translation.dart';

class ErrorModel {
  String message;

  ErrorModel({required this.message});

  factory ErrorModel.fromJson(Map<String, dynamic> json) {
    return ErrorModel(message: json['message'] ?? 'Something went wrong'.tr);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    return data;
  }
}
