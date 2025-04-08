import '../../../feature/modules/chat/domain/entities/chat.dart';

class SendMessageResponse {
  final bool? success;
  final String? message;
  final SendMessageData? data;

  SendMessageResponse({
    this.success,
    this.message,
    this.data,
  });

  factory SendMessageResponse.fromJson(Map<String, dynamic> json) => SendMessageResponse(
        success: json['success'],
        message: json['message'],
        data: json['data'] == null ? null : SendMessageData.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'data': data?.toJson(),
      };
}

class SendMessageData {
  final int? id;
  final int? userId;
  final List<Message>? messages;
  final int? unreadMessagesCount;
  final Message? lastMessage;

  SendMessageData({
    this.id,
    this.userId,
    this.messages,
    this.unreadMessagesCount,
    this.lastMessage,
  });

  factory SendMessageData.fromJson(Map<String, dynamic> json) => SendMessageData(
        id: json['id'],
        userId: json['user_id'],
        messages: json['messages'] == null ? [] : List<Message>.from(json['messages']!.map((x) => Message.fromJson(x))),
        unreadMessagesCount: json['unread_messages_count'],
        lastMessage: json['last_message'] == null ? null : Message.fromJson(json['last_message']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'messages': messages == null ? [] : List<dynamic>.from(messages!.map((x) => x.toJson())),
        'unread_messages_count': unreadMessagesCount,
        'last_message': lastMessage?.toJson(),
      };
}
