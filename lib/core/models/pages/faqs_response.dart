class FaqsResponse {
  final int? status;
  final String? message;
  final List<QuestionModel>? data;

  FaqsResponse({this.status, this.message, this.data});

  factory FaqsResponse.fromJson(Map<String, dynamic> json) => FaqsResponse(
        status: json['status'],
        message: json['message'],
        data:
            json['data'] != null ? List<QuestionModel>.from(json['data'].map((x) => QuestionModel.fromJson(x))) : null,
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
  // bool isOpen;

  QuestionModel({
    this.id,
    this.question,
    this.answer,
    // required this.isOpen,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) => QuestionModel(
        id: json['id'],
        question: json['question'],
        answer: json['answer'],
        // isOpen: false,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'question': question,
        'answer': answer,
        // 'is_open': isOpen,
      };
}
