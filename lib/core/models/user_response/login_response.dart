class LoginResponse {
  final int? status;
  final String? message;
  final UserData? data;

  LoginResponse({this.status, this.message, this.data});

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null ? null : UserData.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data?.toJson(),
      };
}

class UserData {
  final String? token;
  final DeliveryData? user;

  UserData({this.token, this.user});

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
        token: json['token'],
        user: json['delivery'] == null ? null : DeliveryData.fromJson(json['delivery']),
      );

  Map<String, dynamic> toJson() => {
        'token': token,
        'delivery': user?.toJson(),
      };
}

class DeliveryData {
  final int? id;
  final String? fName;
  final String? lName;
  final String? fullName;
  final String? uuid;
  final String? phone;
  final String? email;
  final String? status;
  final City? city;
  final City? region;
  final String? createdAt;

  DeliveryData({
    this.uuid,
    this.id,
    this.fName,
    this.lName,
    this.fullName,
    this.phone,
    this.email,
    this.status,
    this.city,
    this.region,
    this.createdAt,
  });

  factory DeliveryData.fromJson(Map<String, dynamic> json) => DeliveryData(
        id: json['id'],
        fName: json['fname'],
        lName: json['lname'],
        fullName: json['full_name'],
        uuid: json['uuid'],
        phone: json['phone'],
        email: json['email'],
        status: json['status'],
        city: json['city'] == null ? null : City.fromJson(json['city']),
        region: json['region'] == null ? null : City.fromJson(json['region']),
        createdAt: json['created_at'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'fname': fName,
        'lname': lName,
        'full_name': fullName,
        'uuid': uuid,
        'phone': phone,
        'email': email,
        'status': status,
        'city': city?.toJson(),
        'region': region?.toJson(),
        'created_at': createdAt,
      };
}

class City {
  final int? id;
  final String? name;

  City({this.id, this.name});

  factory City.fromJson(Map<String, dynamic> json) => City(id: json['id'], name: json['name']);

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
