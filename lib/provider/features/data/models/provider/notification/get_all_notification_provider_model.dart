class GetAllNotificationProviderModel {
  bool? success;
  String? message;
  NotificationData? data;

  GetAllNotificationProviderModel({this.success, this.message, this.data});

  GetAllNotificationProviderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null
        ? NotificationData.fromJson(json['data'])
        : null;
  }
}

class NotificationData {
  int? unreadNotificationsCount;
  List<Notifications>? notifications;

  NotificationData({this.unreadNotificationsCount, this.notifications});

  NotificationData.fromJson(Map<String, dynamic> json) {
    unreadNotificationsCount = json['unread_notifications_count'];
    if (json['notifications'] != null) {
      notifications = <Notifications>[];
      json['notifications'].forEach((v) {
        notifications!.add(Notifications.fromJson(v));
      });
    }
  }
}

class Notifications {
  String? id;
  bool? isRead;
  String? createdAtForHumans;
  String? createdAt;
  String? notificationType;
  String? title;
  String? body;

  Notifications.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    isRead = json['is_read'];
    createdAtForHumans = json['created_at_for_humans']?.toString();
    createdAt = json['created_at']?.toString();
    notificationType = json['notification_type']?.toString();
    title = json['title']?.toString();
    body = json['body']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['is_read'] = isRead;
    data['created_at_for_humans'] = createdAtForHumans;
    data['created_at'] = createdAt;
    data['notification_type'] = notificationType;
    data['title'] = title;
    data['body'] = body;
    return data;
  }
}
