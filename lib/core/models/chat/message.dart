class Message {
  final String? sender;
  final int? senderId;
  final String? message;
  final int? isReadByFamily;
  final int? isReadByUser;
  final String? createdAt;

  Message({
    this.sender,
    this.senderId,
    this.message,
    this.isReadByFamily,
    this.isReadByUser,
    this.createdAt,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        sender: json['sender'],
        senderId: json['sender_id'],
        message: json['message'],
        isReadByFamily: json['is_read_by_family'],
        isReadByUser: json['is_read_by_user'],
        createdAt: json['created_at'],
      );

  Map<String, dynamic> toJson() => {
        'sender': sender,
        'sender_id': senderId,
        'message': message,
        'is_read_by_family': isReadByFamily,
        'is_read_by_user': isReadByUser,
        'created_at': createdAt,
      };
}
