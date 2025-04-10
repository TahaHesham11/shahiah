class CommissionAllModel {
  bool? success;
  String? message;
  CommissionData? data;

  CommissionAllModel({this.success, this.message, this.data});

  factory CommissionAllModel.fromJson(Map<String, dynamic> json) {
    return CommissionAllModel(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null ? CommissionData.fromJson(json['data']) : null,
    );
  }
}

class CommissionData {
  List<Commission>? data;
  Meta? meta;

  CommissionData({this.data, this.meta});

  factory CommissionData.fromJson(Map<String, dynamic> json) {
    return CommissionData(
      data: json['data'] != null
          ? (json['data'] as List).map((v) => Commission.fromJson(v)).toList()
          : null,
      meta: json['meta'] != null ? Meta.fromJson(json['meta']) : null,
    );
  }
}

class Commission {
  int? id;
  String? amountSold;
  String? amountDue;
  String? amountPaid;
  String? paymentMethod;
  String? createdAt;

  Commission({
    this.id,
    this.amountSold,
    this.amountDue,
    this.amountPaid,
    this.paymentMethod,
    this.createdAt,
  });

  factory Commission.fromJson(Map<String, dynamic> json) {
    return Commission(
      id: json['id'],
      amountSold: json['amount_sold'],
      amountDue: json['amount_due'],
      amountPaid: json['amount_paid'],
      paymentMethod: json['payment_method'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount_sold': amountSold,
      'amount_due': amountDue,
      'amount_paid': amountPaid,
      'payment_method': paymentMethod,
      'created_at': createdAt,
    };
  }
}

class Meta {
  int? currentPage;
  String? firstPageUrl;
  String? prevPageUrl;
  String? nextPageUrl;
  String? lastPageUrl;
  int? lastPage;
  int? perPage;
  int? total;

  Meta({
    this.currentPage,
    this.firstPageUrl,
    this.prevPageUrl,
    this.nextPageUrl,
    this.lastPageUrl,
    this.lastPage,
    this.perPage,
    this.total,
  });

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(
      currentPage: json['current_page'],
      firstPageUrl: json['first_page_url'],
      prevPageUrl: json['prev_page_url'],
      nextPageUrl: json['next_page_url'],
      lastPageUrl: json['last_page_url'],
      lastPage: json['last_page'],
      perPage: json['per_page'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'first_page_url': firstPageUrl,
      'prev_page_url': prevPageUrl,
      'next_page_url': nextPageUrl,
      'last_page_url': lastPageUrl,
      'last_page': lastPage,
      'per_page': perPage,
      'total': total,
    };
  }
}
