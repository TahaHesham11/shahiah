class CommissionBankModel {
  bool? success;
  String? message;
  Data? data;

  CommissionBankModel({this.success, this.message, this.data});

  CommissionBankModel.fromJson(Map<String, dynamic> json) {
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
  String? amountSold;
  String? amountDue;
  String? amountPaid;
  String? paymentMethod;
  String? createdAt;
  TransferData? transferData;
  String? image;

  Data(
      {this.id,
      this.amountSold,
      this.amountDue,
      this.amountPaid,
      this.paymentMethod,
      this.createdAt,
      this.transferData,
      this.image});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    amountSold = json['amount_sold'];
    amountDue = json['amount_due'];
    amountPaid = json['amount_paid'];
    paymentMethod = json['payment_method'];
    createdAt = json['created_at'];
    transferData = json['transfer_data'] != null
        ? TransferData.fromJson(json['transfer_data'])
        : null;
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['amount_sold'] = amountSold;
    data['amount_due'] = amountDue;
    data['amount_paid'] = amountPaid;
    data['payment_method'] = paymentMethod;
    data['created_at'] = createdAt;
    if (transferData != null) {
      data['transfer_data'] = transferData!.toJson();
    }
    data['image'] = image;
    return data;
  }
}

class TransferData {
  String? name;
  String? email;
  String? phone;

  TransferData({this.name, this.email, this.phone});

  TransferData.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['email'] = email;
    data['phone'] = phone;
    return data;
  }
}
