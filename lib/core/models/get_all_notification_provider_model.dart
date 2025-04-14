class NotificationResponse {
  final bool? success;
  final String? message;
  final NotificationModel? data;

  NotificationResponse({this.success, this.message, this.data});

  factory NotificationResponse.fromJson(Map<String, dynamic> json) {
    return NotificationResponse(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? NotificationModel.fromJson(json['data']) : null,
    );
  }
}

class NotificationModel {
  final int? unreadNotificationsCount;
  final List<NotificationData>? notifications;

  NotificationModel({this.unreadNotificationsCount, this.notifications});

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      unreadNotificationsCount: json['unread_notifications_count'],
      notifications: json['notifications'] != null
          ? (json['notifications'] as List).map((i) => NotificationData.fromJson(i)).toList()
          : null,
    );
  }
}

class NotificationData {
  final String? id;
  final bool? isRead;
  final String? createdAtForHumans;
  final DateTime? createdAt;
  final String? notificationType;
  final String? title;
  final String? body;
  NotificationData(
      {this.id, this.isRead, this.createdAtForHumans, this.createdAt, this.notificationType, this.title, this.body});

  factory NotificationData.fromJson(Map<String, dynamic> json) {
    return NotificationData(
      id: json['id']?.toString(),
      isRead: json['is_read'],
      createdAtForHumans: json['created_at_for_humans']?.toString(),
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at']) : null,
      notificationType: json['notification_type']?.toString(),
      title: json['title']?.toString(),
      body: json['body']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['is_read'] = isRead;
    data['created_at_for_humans'] = createdAtForHumans;
    data['created_at'] = createdAt?.toIso8601String();
    data['notification_type'] = notificationType;
    data['title'] = title;
    data['body'] = body;
    return data;
  }
}
