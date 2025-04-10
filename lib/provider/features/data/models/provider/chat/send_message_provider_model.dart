class SendMessageProviderModel {
  bool? success;
  String? message;
  Data? data;

  SendMessageProviderModel({this.success, this.message, this.data});

  SendMessageProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  int? userId;
  List<Messages>? messages;
  int? unreadMessagesCount;
  Messages? lastMessage;

  Data(
      {this.id,
        this.userId,
        this.messages,
        this.unreadMessagesCount,
        this.lastMessage});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    if (json['messages'] != null) {
      messages = <Messages>[];
      json['messages'].forEach((v) {
        messages!.add(Messages.fromJson(v));
      });
    }
    unreadMessagesCount = json['unread_messages_count'];
    lastMessage = json['last_message'] != null
        ? Messages.fromJson(json['last_message'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    if (messages != null) {
      data['messages'] = messages!.map((v) => v.toJson()).toList();
    }
    data['unread_messages_count'] = unreadMessagesCount;
    if (lastMessage != null) {
      data['last_message'] = lastMessage!.toJson();
    }
    return data;
  }
}

class Messages {
  String? sender;
  int? senderId;
  String? message;
  int? isReadByFamily;
  int? isReadByUser;
  String? createdAt;

  Messages(
      {this.sender,
        this.senderId,
        this.message,
        this.isReadByFamily,
        this.isReadByUser,
        this.createdAt});

  Messages.fromJson(Map<String, dynamic> json) {
    sender = json['sender'];
    senderId = json['sender_id'];
    message = json['message'];
    isReadByFamily = json['is_read_by_family'];
    isReadByUser = json['is_read_by_user'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sender'] = sender;
    data['sender_id'] = senderId;
    data['message'] = message;
    data['is_read_by_family'] = isReadByFamily;
    data['is_read_by_user'] = isReadByUser;
    data['created_at'] = createdAt;
    return data;
  }
}
