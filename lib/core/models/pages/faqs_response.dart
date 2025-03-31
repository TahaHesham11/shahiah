class FaqsResponse {
  final int? status;
  final String? message;
  final List<QuestionModel>? data;

  FaqsResponse({this.status, this.message, this.data});

  factory FaqsResponse.fromJson(Map<String, dynamic> json) => FaqsResponse(
        status: json['status'],
        message: json['message'],
        data: json['data'] != null ? List<QuestionModel>.from(json['data'].map((x) => QuestionModel.fromJson(x))) : [],
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class QuestionModel {
  final int? id;
  final String? question;
  final String? answer;
  final String? seoTitle;
  final String? seoUrl;
  final String? seoDescription;

  bool isOpen;

  QuestionModel({
    this.id,
    this.question,
    this.answer,
    this.seoTitle,
    this.seoUrl,
    this.seoDescription,
    required this.isOpen,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) => QuestionModel(
        id: json['id'],
        question: json['question'],
        answer: json['answer'],
        seoDescription: json['seo_description'],
        seoTitle: json['seo_title'],
        seoUrl: json['seo_url'],
        isOpen: false,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'question': question,
        'answer': answer,
        'seo_description': seoDescription,
        'seo_title': seoTitle,
        'seo_url': seoUrl,
        'is_open': isOpen,
      };
}
