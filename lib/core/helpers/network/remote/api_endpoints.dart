import '../../../../feature/auth/login/login_imports.dart';
import '../../di/di.dart';
import '../../local/cache_helper.dart';
import '../../local/enum_init.dart';

class EndPoints {
  static String get _userType =>
      di<CacheHelper>().get(CachingKey.userType) ?? UserType.user.name;

  /// user
  static String get login => '$_userType/login';
  static String get register => '$_userType/register';
  static String get logout => '$_userType/logout';
  static String get deleteAccount => '$_userType/delete-account';
  static String get profile => '$_userType/profile';
  static String get resetPassword => '$_userType/reset-password';
  static String get verifyAccount => '$_userType/verify-account';
  static String get resendOtp => '$_userType/verify-mobile-code';
  static String get verifyEmailCode => '$_userType/verify-email-code';
  static String get resetPasswordCode => '$_userType/reset-password-code';
  static String get verifyCode => '$_userType/verify-code';

  static String get countries => '/api/countries';
  static String regions(int countryId) =>
      '/api/regions?filter[country]=$countryId';
  static String cities(int regionId) => '/api/cities?filter[region]=$regionId';
  static String districts(int cityId) => '/api/districts?filter[city]=$cityId';

  /// home
  static String get slider => '/api/sliders';
  static String get families => '$_userType/families';
  static String toggleFavoriteFamilies(String id) =>
      '$_userType/families/$id/favorite';
  static String get categories => '$_userType/categories';
  static String get meals => '$_userType/meals';
  static String get favorites => '$_userType/favorites';
  static String get toggleNotifications => '$_userType/toggle-notifications';

  /// settings
  static String get contactUs => 'https://shahia.code7x.com/api/contact-us';
  static String get faqs => 'https://shahia.code7x.com/api/faqs';

  static String get settings => 'https://shahia.code7x.com/api/settings';
  // static String get pages => '$_userType/pages';

  /// chat
  static String get chats => '$_userType/chat';
  static String get sendChat => '$_userType/chat/send';

  static String get forgotPassword => '$_userType/forget-password';
  static String get verifyResetPassword => '$_userType/verify-reset-code';
  static String get requestNewCode => '$_userType/verify-mobile-code';
  static String get changePassword => '$_userType/change-password';

  //-------------------------"(Global)"-----------------//
  static String get statistics => '$_userType/statistics';
  static String get familyToggle => '$_userType/family/toggle';

  //////////////////////////(Commission)//////////////////////
  static String get bankCommission => '$_userType/commissions/bank-transfer';
  static String get amount => '$_userType/commissions/calculate-amount';
  static String get commissions => '$_userType/commissions';

  static String get notifications => '$_userType/notifications';
  static String get notificationsReadAll => '$_userType/notifications/read-all';
  static String readOneNotification(String id) =>
      '$_userType/notifications/$id/read';

  static String deleteOneMeals(int id) => '$_userType/meals/$id';
  static String updateMeals(int id) => '$_userType/meals/$id';
  static String showOneMeals(int id) => '$_userType/meals/$id';
}

// class UserConstantApi {
//   static String seller(int id) => '$_userType' '/sellers/$id';
//
//   static String favouriteSeller(int id) => '$_userType' '/sellers/$id/favourite';
//
//   static String reportSeller(int id) => '$_userType' '/sellers/$id/report';
//   static String categories = '$_userType' '/categories';
//
//   static String products(int id) => '$_userType' '/products?seller_id=$id';
//
//   static String product(int id) => '$_userType' '/products/$id';
//
//   static String favouriteProduct(int id) => '$_userType' '/products/$id/favourite';
//
//   static String reportProduct(int id) => '$_userType' '/products/$id/report';
//   static String favourites = '$_userType' '/favourites';
//   static String notifications = '$_userType' '/notifications';
//
//   static String markAllNotificationsAsRead = '$_userType' '/notifications/mark-all-as-read';
//
//   static String markNotificationAsRead(String id) => '$_userType' '/notifications/$id/mark-as-read';
//
//   static String deleteNotification(String id) => '$_userType' '/notifications/$id';
//   static String deleteAllNotifications = '$_userType' '/notifications/delete-all-notifications';
//
//   static String cart = '$_userType' '/cart';
//   static String cartAdd = '$_userType' '/cart/add';
//   static String cartClear = '$_userType' '/cart/clear';
//   static String deleteProductFromCart = '$_userType' '/cart/delete';
//   static String repairRequests = '$_userType' '/repair-requests';
//
//   static String repairRequest(int id) => '$_userType' '/repair-requests/$id';
//   static String sendRepairRequest = '$_userType' '/repair-requests';
//
//   static String acceptOffer(int id) => '$_userType' '/repair-requests/$id/accept-offer';
//
//   static String pay(int id) => '$_userType' '/repair-requests/$id/pay';
//
//   static String acceptDropOfRequest(int id) => '$_userType' '/repair-requests/$id/accept-drop-of-request';
//   static String shippingAddresses = '$_userType' '/shipping-addresses';
//
//   static String shippingAddress(int id) => '$_userType' '/shipping-addresses/$id';
//
//   static String setDefaultShippingAddress(int id) => '$_userType' '/shipping-addresses/$id/set-default';
//   static String wallet = '$_userType' '/wallet';
//   static String generatePaymentUrl = '$_userType' '/wallet/generate-payment-url';
//   static String orders = '$_userType' '/orders';
//   static String processingOrders = '$_userType' '/orders?filter[status]=processing';
//   static String completedOrders = '$_userType' '/orders?filter[status]=completed';
//   static String cancelledOrders = '$_userType' '/orders?filter[status]=canceled';
//
//   static String order(int id) => '$_userType' '/orders/$id';
//
//   static String orderPay(int id) => '$_userType' '/orders/$id/pay';
//
//   static String acceptDropRequest(int id) => '$_userType' '/repair-requests/$id/accept-drop-of-request';
//
//   static String orderReview(int orderId, int productId) => '$_userType' '/orders/$orderId/products/$productId/review';
// }
