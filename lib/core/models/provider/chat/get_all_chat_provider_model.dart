class GetAllChatsProviderModel {
  bool? success;
  String? message;
  List<ChatData>? data;

  GetAllChatsProviderModel({this.success, this.message, this.data});

  GetAllChatsProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ChatData>[];
      json['data'].forEach((v) {
        data!.add(ChatData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ChatData {
  int? id;
  String? user;
  int? userId;
  int? unreadMessagesCount;
  Null image;
  Null thumbnail;
  LastMessage? lastMessage;

  ChatData({this.id, this.user, this.userId, this.unreadMessagesCount, this.image, this.thumbnail, this.lastMessage});

  ChatData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    user = json['user'];
    userId = json['user_id'];
    unreadMessagesCount = json['unread_messages_count'];
    image = json['image'];
    thumbnail = json['thumbnail'];
    lastMessage = json['last_message'] != null ? LastMessage.fromJson(json['last_message']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user'] = user;
    data['user_id'] = userId;
    data['unread_messages_count'] = unreadMessagesCount;
    data['image'] = image;
    data['thumbnail'] = thumbnail;
    if (lastMessage != null) {
      data['last_message'] = lastMessage!.toJson();
    }
    return data;
  }
}

class LastMessage {
  String? sender;
  int? senderId;
  String? message;
  int? isReadByFamily;
  int? isReadByUser;
  String? createdAt;

  LastMessage({this.sender, this.senderId, this.message, this.isReadByFamily, this.isReadByUser, this.createdAt});

  LastMessage.fromJson(Map<String, dynamic> json) {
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
