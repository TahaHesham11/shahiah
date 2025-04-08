import 'message.dart';

class ShowChatResponse {
  final bool? success;
  final String? message;
  final ShowChatData? data;

  ShowChatResponse({this.success, this.message, this.data});

  factory ShowChatResponse.fromJson(Map<String, dynamic> json) => ShowChatResponse(
        success: json['success'],
        message: json['message'],
        data: json['data'] == null ? null : ShowChatData.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {'success': success, 'message': message, 'data': data?.toJson()};
}

class ShowChatData {
  final int? id;
  final int? userId;
  final List<Message>? messages;
  final int? unreadMessagesCount;
  final Message? lastMessage;

  ShowChatData({
    this.id,
    this.userId,
    this.messages,
    this.unreadMessagesCount,
    this.lastMessage,
  });

  factory ShowChatData.fromJson(Map<String, dynamic> json) => ShowChatData(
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
