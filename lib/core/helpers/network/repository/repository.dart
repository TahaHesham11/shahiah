part of 'repository_imports.dart';

abstract class Repository {
  Future<Either<dynamic, LoginResponse>> login({required String phone, required String password});

  Future<Either<dynamic, LoginResponse>> signup(
      {required String name, required String email, required String phone, required String password});

  Future<Either<dynamic, GeneralResponse>> logout();

  Future<Either<dynamic, GeneralResponse>> deleteAccount();

  Future<Either<dynamic, GeneralResponse>> resentOtp({required String phone});

  Future<Either<dynamic, LoginResponse>> resendOtpWithoutToken({required String phone});

  Future<Either<dynamic, GeneralResponse>> verifyOtp({required String otp});

  Future<Either<dynamic, GeneralResponse>> resetPassword({required String password, required String confirmPassword});

  Future<Either<dynamic, DeliveryData>> profile();

  Future<Either<dynamic, DeliveryData>> editProfile({
    required String fname,
    required String lname,
    required String phone,
    required String cityId,
  });

  Future<Either<dynamic, SettingsResponse>> getSetting();

  Future<Either<dynamic, ContentResponse>> getStaticPages(int value);

  Future<Either<dynamic, FaqsResponse>> getFaqs();

  Future<Either<dynamic, GeneralResponse>> contactUs(
      {required String subject, required String type, required String message});

  Future<Either<dynamic, RegionResponse>> getRegion();

  Future<Either<dynamic, RegionResponse>> getCity(int id);

  Future<Either<dynamic, NotificationsResponse>> getAllNotifications();

  // Future<Either<dynamic, GeneralResponse>> markAsRead(int id);

  Future<Either<dynamic, GeneralResponse>> markAllAsRead();

  // Future<Either<dynamic, GeneralResponse>> deleteNotification(int id);

  Future<Either<dynamic, GeneralResponse>> deleteAllNotifications();

  Future<Either<dynamic, OrdersResponse>> getAllOrders([OrderStatus? state]);

  Future<Either<dynamic, OrderByIdResponse>> getOrderById(String id);

  Future<Either<dynamic, GeneralResponse>> acceptRejectOrder(String id, bool accept);

  Future<Either<dynamic, GeneralResponse>> updateStatus(String id, OrderStatus status);

  Future<Either<dynamic, GeneralResponse>> reportProblem(String id, String problem);

  Future<Either<dynamic, GeneralResponse>> changeLang(String lang);

  Future<Either<dynamic, GeneralResponse>> changeNotificationStata();
}
