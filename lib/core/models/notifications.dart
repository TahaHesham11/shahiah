class NotificationsResponse {
  final int? status;
  final String? message;
  final List<NotificationsData>? data;

  NotificationsResponse({this.status, this.message, this.data});

  factory NotificationsResponse.fromJson(Map<String, dynamic> json) => NotificationsResponse(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null
            ? []
            : List<NotificationsData>.from(json['data']!.map((x) => NotificationsData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class NotificationsData {
  final String? id;
  final int? isRead;
  final dynamic readAt;
  final String? createdAtForHumans;
  final DateTime? createdAt;
  final String? notificationType;
  final String? title;
  final String? body;
  final String? link;
  final dynamic image;

  NotificationsData({
    this.id,
    this.isRead,
    this.readAt,
    this.createdAtForHumans,
    this.createdAt,
    this.notificationType,
    this.title,
    this.body,
    this.link,
    this.image,
  });

  factory NotificationsData.fromJson(Map<String, dynamic> json) => NotificationsData(
        id: json['id'],
        isRead: json['is_read'],
        readAt: json['read_at'],
        createdAtForHumans: json['created_at_for_humans'],
        createdAt: DateTime.parse(json['created_at']),
        notificationType: json['notification_type'],
        title: json['title'],
        body: json['body'],
        link: json['link'],
        image: json['image'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'is_read': isRead,
        'read_at': readAt,
        'created_at_for_humans': createdAtForHumans,
        'created_at': createdAt!.toIso8601String(),
        'notification_type': notificationType,
        'title': title,
        'body': body,
        'link': link,
        'image': image,
      };
}
