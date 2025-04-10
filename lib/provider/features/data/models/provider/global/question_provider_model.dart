class QuestionProviderModel {
  bool? success;
  String? message;
  List<QuestionData>? data;

  QuestionProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <QuestionData>[];
      json['data'].forEach((v) {
        data!.add(QuestionData.fromJson(v));
      });
    }
  }
}

class QuestionData {
  int? id;
  String? question;
  String? answer;
  Null seoTitle;
  Null seoUrl;
  Null seoDescription;

  QuestionData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    question = json['question'];
    answer = json['answer'];
    seoTitle = json['seo_title'];
    seoUrl = json['seo_url'];
    seoDescription = json['seo_description'];
  }
}
