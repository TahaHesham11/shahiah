class StatisticsProviderModel {
  bool? success;
  String? message;
  Data? data;

  StatisticsProviderModel({this.success, this.message, this.data});

  StatisticsProviderModel.fromJson(Map<String, dynamic> json) {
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
  int? totalMeals;
  int? categories;
  int? imagesCount;
  int? chatCount;
  int? views;

  Data(
      {this.totalMeals,
      this.categories,
      this.imagesCount,
      this.chatCount,
      this.views});

  Data.fromJson(Map<String, dynamic> json) {
    totalMeals = json['total_meals'];
    categories = json['categories'];
    imagesCount = json['images_count'];
    chatCount = json['chat_count'];
    views = json['views'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total_meals'] = totalMeals;
    data['categories'] = categories;
    data['images_count'] = imagesCount;
    data['chat_count'] = chatCount;
    data['views'] = views;
    return data;
  }
}
