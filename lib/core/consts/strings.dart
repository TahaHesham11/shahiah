import '../helpers/di/di.dart';
import '../helpers/local/cache_helper.dart';
import '../helpers/local/enum_init.dart';

class AppStrings {
  static String baseUrl = 'https://shahia.code7x.com/';
  static String userType = di<CacheHelper>().get(CachingKey.userType) ?? 'user';
  static const String font = 'DiodrumArabic';

  static const String unauthenticatedMessage =
      'You are logged in on another device. For security, only one active session is allowed at a time.';
  static const String placeHolderImg =
      'https://shahia.code7x.com/storage/120/%D8%A7%D8%B3%D9%84%D8%A7%D9%85-%D8%AA%D8%AC%D8%B1%D8%A8%D8%A9-image.png';
}

class PusherConfig {
  PusherConfig._();

  /// default pusher data
  static const String cluster = 'eu';
  static const String apiKey = '694a12651a756f5654d5';

  /// chat pusher data
  static const String chatEventName = '';
  static const String chatChannelName = 'private-chat.';
}
