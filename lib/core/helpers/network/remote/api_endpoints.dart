class EndPoints {
  /// user
  static const String login = '/user/login';

  /// provider
  static const String register = '/user/register';
  static const String logout = '/user/logout';
  static const String deleteAccount = '/user/delete-account';
  static const String profile = '/user/profile';
  static const String resetPassword = '/user/reset-password';
  static const String verifyAccount = '/user/verify-account';
  static const String resendOtp = '/user/verify-mobile-code';
  static const String verifyEmailCode = '/user/verify-email-code';
  static const String resetPasswordCode = '/user/reset-password-code';
  static const String verifyCode = '/user/verify-code';
  static String countries = '/api/countries';
  static String regions(int countryId) => '/api/regions?filter[country]=$countryId';
  static String cities(int regionId) => '/api/cities?filter[region]=$regionId';
  static String districts(int cityId) => '/api/districts?filter[city]=$cityId';

  /// home
  static const String slider = '/api/sliders';
  static const String families = '/user/families';
  static String toggleFavoriteFamilies(String id) => '/user/families/$id/favorite';
  static const String categories = '/user/categories';
  static const String meals = '/user/meals';
  static const String favorites = '/user/favorites';

  /// settings
  static const String contactUs = '/api/contact-us';
  static const String faqs = '/api/faqs';
  static const String settings = '/api/settings';

  /// chat

  static const String chats = '/user/chat';
  static const String sendChat = '/user/chat/send';
}
