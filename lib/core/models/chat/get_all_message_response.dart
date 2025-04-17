import 'message.dart';

class GetAllMessageResponse {
  final bool? success;
  final String? message;
  final int? totalUnreadMessages;
  final List<GetAllMessage>? data;

  GetAllMessageResponse({this.success, this.message, this.totalUnreadMessages, this.data});

  factory GetAllMessageResponse.fromJson(Map<String, dynamic> json) => GetAllMessageResponse(
        success: json['success'],
        message: json['message'],
        totalUnreadMessages: json['total_unread_messages'],
        data: json['data'] == null ? [] : List<GetAllMessage>.from(json['data']!.map((x) => GetAllMessage.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'success': success,
        'message': message,
        'total_unread_messages': totalUnreadMessages,
        'data': data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class GetAllMessage {
  final int? id;

  // for family
  final String? userName;
  final int? userId;
  // for user
  final String? familyName;
  final int? familyId;

  final int? unreadMessagesCount;
  final String? image;
  final String? thumbnail;
  final Message? lastMessage;

  GetAllMessage({
    this.familyName,
    this.familyId,
    this.id,
    this.userName,
    this.userId,
    this.unreadMessagesCount,
    this.image,
    this.thumbnail,
    this.lastMessage,
  });

  factory GetAllMessage.fromJson(Map<String, dynamic> json) => GetAllMessage(
        id: json['id'],
        userName: json['user'],
        userId: json['user_id'],
        familyName: json['family'],
        familyId: json['family_id'],
        unreadMessagesCount: json['unread_messages_count'],
        image: json['image'],
        thumbnail: json['thumbnail'],
        lastMessage: json['last_message'] == null ? null : Message.fromJson(json['last_message']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'user': userName,
        'user_id': userId,
        'family': familyName,
        'family_id': familyId,
        'unread_messages_count': unreadMessagesCount,
        'image': image,
        'thumbnail': thumbnail,
        'last_message': lastMessage?.toJson(),
      };
}
