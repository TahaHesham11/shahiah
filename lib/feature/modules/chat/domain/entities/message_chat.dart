class MessageChatResponse {
  final Data data;
  final int status;

  MessageChatResponse({required this.data, required this.status});

  MessageChatResponse copyWith({
    Data? data,
    int? status,
  }) =>
      MessageChatResponse(
        data: data ?? this.data,
        status: status ?? this.status,
      );

  factory MessageChatResponse.fromJson(Map<String, dynamic> json) =>
      MessageChatResponse(
        data: Data.fromJson(json['data']),
        status: json['status'],
      );

  Map<String, dynamic> toJson() => {'data': data.toJson(), 'status': status};
}

class Data {
  final int id;
  final int fromId;
  final String fromType;
  final int toId;
  final String toType;
  final String messageText;
  final String readedAt;

  Data({
    required this.id,
    required this.fromId,
    required this.fromType,
    required this.toId,
    required this.toType,
    required this.messageText,
    required this.readedAt,
  });

  Data copyWith({
    int? id,
    int? fromId,
    String? fromType,
    int? toId,
    String? toType,
    String? messageText,
    String? readedAt,
  }) =>
      Data(
        id: id ?? this.id,
        fromId: fromId ?? this.fromId,
        fromType: fromType ?? this.fromType,
        toId: toId ?? this.toId,
        toType: toType ?? this.toType,
        messageText: messageText ?? this.messageText,
        readedAt: readedAt ?? this.readedAt,
      );

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json['id'],
        fromId: json['from_id'],
        fromType: json['from_type'],
        toId: json['to_id'],
        toType: json['to_type'],
        messageText: json['message_text'],
        readedAt: json['readed_at'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'from_id': fromId,
        'from_type': fromType,
        'to_id': toId,
        'to_type': toType,
        'message_text': messageText,
        'readed_at': readedAt,
      };
}
