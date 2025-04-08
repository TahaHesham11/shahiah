class AppStrings {
  static const String baseUrl = 'https://api.shahiah.com';
  static const String font = 'DiodrumArabic';
  static const String unauthenticatedMessage =
      'You are logged in on another device. For security, only one active session is allowed at a time.';
  static const String placeHolderImg =
      'https://api.shahiah.com/storage/120/%D8%A7%D8%B3%D9%84%D8%A7%D9%85-%D8%AA%D8%AC%D8%B1%D8%A8%D8%A9-image.png';
}

class PusherConfig {
  PusherConfig._();

  /// default pusher data
  static const String cluster = 'mt1';
  static const String apiKey = '07c02efaeaf4fce2f065';

  /// chat pusher data
  static const String chatEventName = 'new_chat';
  static const String chatChannelName = 'chat.';

  /// trip pusher data
  static const String tripEventName = 'user_create_trip';
  static const String tripChannelName = 'new_trip.';
}
