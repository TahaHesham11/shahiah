class FCMModel {
  String? messageId;
  Notification? notification;
  // dynamic senderId;
  dynamic category;
  // String? collapseKey;
  // bool? contentAvailable;
  // int? from;
  // dynamic messageType;
  // bool? mutableContent;
  // int? sentTime;
  // dynamic threadId;
  // int? ttl;

  FCMModel({
    this.messageId,
    this.notification,
    // this.senderId,
    this.category,
    // this.collapseKey,
    // this.contentAvailable,
    // this.from,
    // this.messageType,
    // this.mutableContent,
    // this.sentTime,
    // this.threadId,
    // this.ttl,
  });

  factory FCMModel.fromJson(Map<String, dynamic> json) => FCMModel(
        messageId: json['messageId'],
        notification:
            json['notification'] == null ? null : Notification.fromJson(json['notification']),
        // senderId: json['senderId'],
        category: json['category'],
        // collapseKey: json['collapseKey'] ?? '',
        // contentAvailable: json['contentAvailable'],
        // from: json['from'],
        // messageType: json['messageType'],
        // mutableContent: json['mutableContent'],
        // sentTime: json['sentTime'],
        // threadId: json['threadId'],
        // ttl: json['ttl'],
      );
}

class Notification {
  String? title;
  String? body;
  // List<dynamic>? titleLocArgs;
  // dynamic titleLocKey;
  // List<dynamic>? bodyLocArgs;
  // dynamic bodyLocKey;
  // Android? android;
  // dynamic apple;
  // dynamic web;

  Notification({
    this.title,
    this.body,
    // this.titleLocArgs,
    // this.titleLocKey,
    // this.bodyLocArgs,
    // this.bodyLocKey,
    // this.android,
    // this.apple,
    // this.web,
  });

  factory Notification.fromJson(Map<String, dynamic> json) => Notification(
        title: json['title'],
        body: json['body'],
        // titleLocArgs: List<dynamic>.from(json['titleLocArgs'].map((x) => x)),
        // titleLocKey: json['titleLocKey'],
        // bodyLocArgs: List<dynamic>.from(json['bodyLocArgs'].map((x) => x)),
        // bodyLocKey: json['bodyLocKey'],
        // android: Android.fromJson(json['android']),
        // apple: json['apple'],
        // web: json['web'],
      );
}

// class Android {
//   dynamic channelId;
//   dynamic clickAction;
//   dynamic color;
//   dynamic count;
//   dynamic imageUrl;
//   dynamic link;
//   int? priority;
//   dynamic smallIcon;
//   String? sound;
//   dynamic ticker;
//   String? tag;
//   int? visibility;
//
//   Android({
//     this.channelId,
//     this.clickAction,
//     this.color,
//     this.count,
//     this.imageUrl,
//     this.link,
//     this.priority,
//     this.smallIcon,
//     this.sound,
//     this.ticker,
//     this.tag,
//     this.visibility,
//   });
//
//   factory Android.fromJson(Map<String, dynamic> json) => Android(
//         channelId: json['channelId'],
//         clickAction: json['clickAction'],
//         color: json['color'],
//         count: json['count'],
//         imageUrl: json['imageUrl'],
//         link: json['link'],
//         priority: json['priority'],
//         smallIcon: json['smallIcon'],
//         sound: json['sound'],
//         ticker: json['ticker'],
//         tag: json['tag'],
//         visibility: json['visibility'],
//       );
// }
