// https://api.shahiah.com/broadcasting/auth/

class ConstantApi {
  static String baseUrl = "https://api.shahiah.com/provider/";

//----------------------"(Auth)"-------------------------//
  static String login = "login";
  static String register = "register";
  static String verifyAccount = "verify-account";
  static String forgotPassword = "forget-password";
  static String verifyResetPassword = "verify-reset-code";
  static String resetPassword = "reset-password";
  static String requestNewCode = "verify-mobile-code";
  static String logout = "logout";
  static String changePassword = "change-password";

  //-------------------------"(Global)"-----------------//
  static String categories = "categories";
  static String contactUs = "contact-us";
  static String settings = "settings";
  static String faqs = "faqs";

  static String profile = "profile";
  static String statistics = "statistics";
  static String familyToggle = "family/toggle";

  //////////////////////////(Commission)//////////////////////
  static String bankCommission = 'commissions/bank-transfer';
  static String amount = 'commissions/calculate-amount';
  static String commissions = 'commissions';

  static String notifications = "notifications";
  static String notificationsReadAll = "notifications/read-all";
  static String readOneNotification(String id) => "notifications/$id/read";

  static String meals = "meals";
  static String category = "categories";
  static String deleteOneMeals(int id) => "meals/$id";
  static String updateMeals(int id) => "meals/$id";
  static String showOneMeals(int id) => "meals/$id";

  static String chat = "chat";
  static String oneChat(int id) => "chat/$id";
  static String sendMessage = "chat/send";
}

class UserConstantApi {
  static String seller(int id) => "sellers/$id";

  static String favouriteSeller(int id) => "sellers/$id/favourite";

  static String reportSeller(int id) => "sellers/$id/report";
  static String categories = "categories";

  static String products(int id) => "products?seller_id=$id";

  static String product(int id) => "products/$id";

  static String favouriteProduct(int id) => "products/$id/favourite";

  static String reportProduct(int id) => "products/$id/report";
  static String favourites = "favourites";
  static String notifications = "notifications";

  static String markAllNotificationsAsRead = "notifications/mark-all-as-read";

  static String markNotificationAsRead(String id) =>
      "notifications/$id/mark-as-read";

  static String deleteNotification(String id) => "notifications/$id";
  static String deleteAllNotifications =
      "notifications/delete-all-notifications";

  static String cart = "cart";
  static String cartAdd = "cart/add";
  static String cartClear = "cart/clear";
  static String deleteProductFromCart = "cart/delete";
  static String repairRequests = "repair-requests";

  static String repairRequest(int id) => "repair-requests/$id";
  static String sendRepairRequest = "repair-requests";

  static String acceptOffer(int id) => "repair-requests/$id/accept-offer";

  static String pay(int id) => "repair-requests/$id/pay";

  static String acceptDropOfRequest(int id) =>
      "repair-requests/$id/accept-drop-of-request";
  static String shippingAddresses = "shipping-addresses";

  static String shippingAddress(int id) => "shipping-addresses/$id";

  static String setDefaultShippingAddress(int id) =>
      "shipping-addresses/$id/set-default";
  static String contactUs = "contact-us";
  static String wallet = "wallet";
  static String generatePaymentUrl = "wallet/generate-payment-url";
  static String orders = "orders";
  static String processingOrders = "orders?filter[status]=processing";
  static String completedOrders = "orders?filter[status]=completed";
  static String cancelledOrders = "orders?filter[status]=canceled";

  static String order(int id) => "orders/$id";

  static String orderPay(int id) => "orders/$id/pay";

  static String acceptDropRequest(int id) =>
      "repair-requests/$id/accept-drop-of-request";

  static String orderReview(int orderId, int productId) =>
      "orders/$orderId/products/$productId/review";
}
