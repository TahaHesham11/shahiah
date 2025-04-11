class EndPoints {
  /// user
  static const String login = '/login';

  static const String register = '/register';
  static const String logout = '/logout';
  static const String deleteAccount = '/delete-account';
  static const String profile = '/profile';
  static const String resetPassword = '/reset-password';
  static const String verifyAccount = '/verify-account';
  static const String resendOtp = '/verify-mobile-code';
  static const String verifyEmailCode = '/verify-email-code';
  static const String resetPasswordCode = '/reset-password-code';
  static const String verifyCode = '/verify-code';
  static String countries = '/api/countries';
  static String regions(int countryId) => '/api/regions?filter[country]=$countryId';
  static String cities(int regionId) => '/api/cities?filter[region]=$regionId';
  static String districts(int cityId) => '/api/districts?filter[city]=$cityId';

  /// home
  static const String slider = '/api/sliders';
  static const String families = '/families';
  static String toggleFavoriteFamilies(String id) => '/families/$id/favorite';
  static const String categories = '/categories';
  static const String meals = '/meals';
  static const String favorites = '/favorites';

  /// settings
  static const String contactUs = 'https://api.shahiah.com/api/contact-us';
  static const String faqs = 'https://api.shahiah.com/api/faqs';
  static const String settings = 'https://api.shahiah.com/api/settings';

  /// chat

  static const String chats = '/chat';
  static const String sendChat = '/chat/send';

  ///
  static String forgotPassword = '/forget-password';
  static String verifyResetPassword = '/verify-reset-code';
  static String requestNewCode = '/verify-mobile-code';
  static String changePassword = '/change-password';

  //-------------------------"(Global)"-----------------//
  static String statistics = '/statistics';
  static String familyToggle = '/family/toggle';

  //////////////////////////(Commission)//////////////////////
  static String bankCommission = '/commissions/bank-transfer';
  static String amount = '/commissions/calculate-amount';
  static String commissions = '/commissions';

  static String notifications = '/notifications';
  static String notificationsReadAll = '/notifications/read-all';
  static String readOneNotification(String id) => 'notifications/$id/read';

  static String deleteOneMeals(int id) => 'meals/$id';
  static String updateMeals(int id) => 'meals/$id';
  static String showOneMeals(int id) => 'meals/$id';
}

class UserConstantApi {
  static String seller(int id) => 'sellers/$id';

  static String favouriteSeller(int id) => 'sellers/$id/favourite';

  static String reportSeller(int id) => 'sellers/$id/report';
  static String categories = '/categories';

  static String products(int id) => 'products?seller_id=$id';

  static String product(int id) => 'products/$id';

  static String favouriteProduct(int id) => 'products/$id/favourite';

  static String reportProduct(int id) => 'products/$id/report';
  static String favourites = '/favourites';
  static String notifications = '/notifications';

  static String markAllNotificationsAsRead = '/notifications/mark-all-as-read';

  static String markNotificationAsRead(String id) => 'notifications/$id/mark-as-read';

  static String deleteNotification(String id) => 'notifications/$id';
  static String deleteAllNotifications = '/notifications/delete-all-notifications';

  static String cart = '/cart';
  static String cartAdd = '/cart/add';
  static String cartClear = '/cart/clear';
  static String deleteProductFromCart = '/cart/delete';
  static String repairRequests = '/repair-requests';

  static String repairRequest(int id) => 'repair-requests/$id';
  static String sendRepairRequest = '/repair-requests';

  static String acceptOffer(int id) => 'repair-requests/$id/accept-offer';

  static String pay(int id) => 'repair-requests/$id/pay';

  static String acceptDropOfRequest(int id) => 'repair-requests/$id/accept-drop-of-request';
  static String shippingAddresses = '/shipping-addresses';

  static String shippingAddress(int id) => 'shipping-addresses/$id';

  static String setDefaultShippingAddress(int id) => 'shipping-addresses/$id/set-default';
  static String wallet = '/wallet';
  static String generatePaymentUrl = '/wallet/generate-payment-url';
  static String orders = '/orders';
  static String processingOrders = '/orders?filter[status]=processing';
  static String completedOrders = '/orders?filter[status]=completed';
  static String cancelledOrders = '/orders?filter[status]=canceled';

  static String order(int id) => 'orders/$id';

  static String orderPay(int id) => 'orders/$id/pay';

  static String acceptDropRequest(int id) => 'repair-requests/$id/accept-drop-of-request';

  static String orderReview(int orderId, int productId) => 'orders/$orderId/products/$productId/review';
}
