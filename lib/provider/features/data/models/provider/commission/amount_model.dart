class AmountProviderModel {
  bool? success;
  String? message;
  Data? data;

  AmountProviderModel({this.success, this.message, this.data});

  AmountProviderModel.fromJson(Map<String, dynamic> json) {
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
  String? amountSold;
  double? amountDue;
  String? paymentReceipt;

  Data({this.amountSold, this.amountDue, this.paymentReceipt});

  Data.fromJson(Map<String, dynamic> json) {
    amountSold = json['amount_sold'];
    amountDue = json['amount_due'];
    paymentReceipt = json['payment_receipt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['amount_sold'] = amountSold;
    data['amount_due'] = amountDue;
    data['payment_receipt'] = paymentReceipt;
    return data;
  }
}
