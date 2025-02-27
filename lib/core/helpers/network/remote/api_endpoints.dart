class EndPoints {
  /// user
  static const String login = 'user/login';

  /// provider
  static const String signup = 'register';
  static const String logout = 'logout';
  static const String deleteAccount = 'delete-account';
  static const String profile = 'profile';
  static const String resetPassword = 'reset-password';
  static const String verifyAccount = 'verify';
  static const String resendOtp = 'resend-OTP';
  static const String resendOtpWithoutToken = 'resend-OTP-without-token';

  /// https://mall-express.code7x.com/api/pages/1'
  static const String getStaticPages = 'pages';

  ///
  ///
  static const String notifications = 'notifications';
  static const String markAllAsRead = 'notifications/mark-all-read';
  static const String deleteAllNotifications = 'notifications/delete-all';

  static const String getAllOrders = 'orders';
  static String getOrderById(String id) => 'orders/$id';
  static String acceptRejectOrder(String id) => 'orders/$id';
  static String updateStatus(String id) => 'orders/$id/update-status';
  static String reportProblem(String id) => 'orders/$id/report-problem';
}
