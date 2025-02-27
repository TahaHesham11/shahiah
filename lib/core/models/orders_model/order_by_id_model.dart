import 'order_model.dart';

class OrderByIdResponse {
  final int? status;
  final String? message;
  final OrdersData? data;

  OrderByIdResponse({
    this.status,
    this.message,
    this.data,
  });

  factory OrderByIdResponse.fromJson(Map<String, dynamic> json) => OrderByIdResponse(
        status: json['status'],
        message: json['message'],
        data: json['data'] == null ? null : OrdersData.fromJson(json['data']),
      );

  Map<String, dynamic> toJson() => {
        'status': status,
        'message': message,
        'data': data?.toJson(),
      };
}
