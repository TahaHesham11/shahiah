class ChatResponse {
  final ChatData data;
  final int status;

  ChatResponse({required this.data, required this.status});

  ChatResponse copyWith({ChatData? data, int? status}) =>
      ChatResponse(data: data ?? this.data, status: status ?? this.status);

  factory ChatResponse.fromJson(Map<String, dynamic> json) => ChatResponse(
        data: ChatData.fromJson(json['data']),
        status: json['status'],
      );

  Map<String, dynamic> toJson() => {'data': data.toJson(), 'status': status};
}

class ChatData {
  final int? id;
  final String? type;
  final String? orderId;
  final int? status;
  final List<Message>? messages;
  final DataUser? user;

  ChatData({
    this.id,
    this.type,
    this.status,
    this.orderId,
    this.messages,
    this.user,
  });

  ChatData copyWith({
    int? id,
    String? type,
    String? orderId,
    List<Message>? messages,
    DataUser? user,
    OrderStatus? status,
  }) =>
      ChatData(
        id: id ?? this.id,
        type: type ?? this.type,
        orderId: orderId ?? this.orderId,
        messages: messages ?? this.messages,
        user: user ?? this.user,
        status: status ?? this.status,
      );

  factory ChatData.fromJson(Map<String, dynamic> json) => ChatData(
        id: json['id'],
        type: json['type'],
        status: json['order_status'].toString().toOrderState,
        orderId: json['order_id'],
        messages: List<Message>.from(json['messages'].map((x) => Message.fromJson(x))),
        user: DataUser.fromJson(json['user']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'order_status': status.toString().toOrderState,
        'order_id': orderId,
        'messages': List<dynamic>.from(messages!.map((x) => x.toJson())),
        'user': user?.toJson(),
      };
}

class Message {
  final int id;
  final int fromId;
  final String? fromType;
  final int toId;
  final String? toType;
  final String? message;
  final String readedAt;

  Message({
    required this.id,
    required this.fromId,
    required this.fromType,
    required this.toId,
    required this.toType,
    required this.message,
    required this.readedAt,
  });

  Message copyWith({
    int? id,
    int? fromId,
    String? fromType,
    int? toId,
    String? toType,
    String? message,
    String? readedAt,
  }) =>
      Message(
        id: id ?? this.id,
        fromId: fromId ?? this.fromId,
        fromType: fromType ?? this.fromType,
        toId: toId ?? this.toId,
        toType: toType ?? this.toType,
        message: message ?? this.message,
        readedAt: readedAt ?? this.readedAt,
      );

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        id: json['id'],
        fromId: json['from_id'],
        fromType: json['from_type'],
        toId: json['to_id'],
        toType: json['to_type'],
        message: json['message_text'],
        readedAt: json['readed_at'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'from_id': fromId,
        'from_type': fromType,
        'to_id': toId,
        'to_type': toType,
        'message_text': message,
        'readed_at': readedAt,
      };
}

class DataUser {
  final UserData user;

  DataUser({required this.user});

  DataUser copyWith({UserData? user}) => DataUser(user: user ?? this.user);

  factory DataUser.fromJson(Map<String, dynamic> json) => DataUser(
        user: UserData.fromJson(json['user']),
      );

  Map<String, dynamic> toJson() => {'user': user.toJson()};
}

class UserData {
  final int id;
  final bool userCompletedProfile;
  final String name;
  final String avatar;
  final String email;
  final String mobile;
  final Info info;
  final String accountShareCode;
  final int accountShareCount;
  final bool isVerified;

  UserData({
    required this.id,
    required this.userCompletedProfile,
    required this.name,
    required this.avatar,
    required this.email,
    required this.mobile,
    required this.info,
    required this.accountShareCode,
    required this.accountShareCount,
    required this.isVerified,
  });

  UserData copyWith({
    int? id,
    bool? userCompletedProfile,
    String? name,
    String? avatar,
    String? email,
    String? mobile,
    Info? info,
    String? accountShareCode,
    int? accountShareCount,
    bool? isVerified,
  }) =>
      UserData(
        id: id ?? this.id,
        userCompletedProfile: userCompletedProfile ?? this.userCompletedProfile,
        name: name ?? this.name,
        avatar: avatar ?? this.avatar,
        email: email ?? this.email,
        mobile: mobile ?? this.mobile,
        info: info ?? this.info,
        accountShareCode: accountShareCode ?? this.accountShareCode,
        accountShareCount: accountShareCount ?? this.accountShareCount,
        isVerified: isVerified ?? this.isVerified,
      );

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
        id: json['id'],
        userCompletedProfile: json['userCompletedProfile'],
        name: json['name'],
        avatar: json['avatar'],
        email: json['email'],
        mobile: json['mobile'],
        info: Info.fromJson(json['info']),
        accountShareCode: json['account_share_code'],
        accountShareCount: json['account_share_count'],
        isVerified: json['is_verified'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'userCompletedProfile': userCompletedProfile,
        'name': name,
        'avatar': avatar,
        'email': email,
        'mobile': mobile,
        'info': info.toJson(),
        'account_share_code': accountShareCode,
        'account_share_count': accountShareCount,
        'is_verified': isVerified,
      };
}

class Info {
  final int id;
  final int userId;
  final dynamic idNumber;
  final dynamic gender;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String genderText;

  Info({
    required this.id,
    required this.userId,
    required this.idNumber,
    required this.gender,
    required this.createdAt,
    required this.updatedAt,
    required this.genderText,
  });

  Info copyWith({
    int? id,
    int? userId,
    dynamic idNumber,
    dynamic gender,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? genderText,
  }) =>
      Info(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        idNumber: idNumber ?? this.idNumber,
        gender: gender ?? this.gender,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        genderText: genderText ?? this.genderText,
      );

  factory Info.fromJson(Map<String, dynamic> json) => Info(
        id: json['id'],
        userId: json['user_id'],
        idNumber: json['id_number'],
        gender: json['gender'],
        createdAt: DateTime.parse(json['created_at']),
        updatedAt: DateTime.parse(json['updated_at']),
        genderText: json['gender_text'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'id_number': idNumber,
        'gender': gender,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt.toIso8601String(),
        'gender_text': genderText,
      };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
