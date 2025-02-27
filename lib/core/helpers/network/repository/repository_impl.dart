part of 'repository_imports.dart';

class RepoImpl extends Repository {
  final DioHelper dioHelper;

  RepoImpl({required this.dioHelper});

  @override
  Future<Either<dynamic, LoginResponse>> login({required String phone, required String password}) async {
    return responseHandling<LoginResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.login,
          data: FormData.fromMap({
            'phone': phone,
            'password': password,
            'device_token': fcmToken,
            'os_type': Platform.isIOS ? 'ios' : 'android',
          }),
        );
        return LoginResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, LoginResponse>> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    return responseHandling<LoginResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.signup,
          data: FormData.fromMap({
            'name': name,
            'email': email,
            'phone': phone,
            'country_code': '+2',
            'password': password,
            'firebase_token': fcmToken,
          }),
        );
        return LoginResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> logout() async {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(EndPoints.logout);
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> deleteAccount() async {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.delete(EndPoints.deleteAccount);
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, DeliveryData>> profile() {
    return responseHandling<DeliveryData>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.profile);
        return DeliveryData.fromJson(f.data['data']);
      },
    );
  }

  @override
  Future<Either<dynamic, DeliveryData>> editProfile({
    required String fname,
    required String lname,
    required String phone,
    required String cityId,
  }) {
    return responseHandling<DeliveryData>(
      onSuccess: () async {
        final f = await dioHelper.put(
          EndPoints.profile,
          data: {
            'fname': fname,
            'lname': lname,
            'phone': phone,
            'city_id': cityId,
          },
        );
        return DeliveryData.fromJson(f.data['data']);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> resentOtp({required String phone}) {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.resendOtp,
          data: FormData.fromMap({'phone': phone}),
        );
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, LoginResponse>> resendOtpWithoutToken({required String phone}) {
    return responseHandling<LoginResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.resendOtpWithoutToken,
          data: FormData.fromMap({
            'country_code': '+2',
            'phone': phone,
          }),
        );
        return LoginResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> resetPassword({
    required String password,
    required String confirmPassword,
  }) {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.resetPassword,
          data: FormData.fromMap({
            'password': password,
            'password_confirmation': confirmPassword,
          }),
        );
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> verifyOtp({required String otp}) {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.verifyAccount,
          data: FormData.fromMap({'code': otp}),
        );
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, ContentResponse>> getStaticPages(int value) {
    return responseHandling<ContentResponse>(
      onSuccess: () async {
        final f = await dioHelper.get('https://mall-express.code7x.com/api/pages/$value');
        return ContentResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, SettingsResponse>> getSetting() {
    return responseHandling<SettingsResponse>(
      onSuccess: () async {
        final f = await dioHelper.get('https://mall-express.code7x.com/api/settings?page=social');
        return SettingsResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, FaqsResponse>> getFaqs() {
    return responseHandling<FaqsResponse>(
      onSuccess: () async {
        final f = await dioHelper.get('https://mall-express.code7x.com/api/faqs');
        return FaqsResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> contactUs(
      {required String subject, required String type, required String message}) {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          'https://mall-express.code7x.com/api/contact-us',
          data: FormData.fromMap({
            'subject': subject,
            'type': type,
            'message': message,
          }),
        );
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, RegionResponse>> getRegion() {
    return responseHandling<RegionResponse>(
      onSuccess: () async {
        final f = await dioHelper.get('https://mall-express.code7x.com/api/regions');
        return RegionResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, RegionResponse>> getCity(int id) {
    return responseHandling<RegionResponse>(
      onSuccess: () async {
        final f = await dioHelper.get('https://mall-express.code7x.com/api/cities?filter[region]=$id');
        return RegionResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, NotificationsResponse>> getAllNotifications() {
    return responseHandling<NotificationsResponse>(
      onSuccess: () async {
        final response = await dioHelper.get(EndPoints.notifications);
        return NotificationsResponse.fromJson(response.data);
      },
    );
  }

  // @override
  // Future<Either<dynamic, GeneralResponse>> markAsRead(int id) {
  //   return responseHandling<GeneralResponse>(
  //     onSuccess: () async {
  //       final response = await dioHelper.put('${EndPoints.notifications}/$id');
  //       return GeneralResponse.fromJson(response.data);
  //     },
  //   );
  // }

  // @override
  // Future<Either<dynamic, GeneralResponse>> deleteNotification(int id) {
  //   return responseHandling<GeneralResponse>(
  //     onSuccess: () async {
  //       final response = await dioHelper.delete('${EndPoints.notifications}/$id');
  //       return GeneralResponse.fromJson(response.data);
  //     },
  //   );
  // }

  @override
  Future<Either<dynamic, GeneralResponse>> markAllAsRead() {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final response = await dioHelper.post(EndPoints.markAllAsRead);
        return GeneralResponse.fromJson(response.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> deleteAllNotifications() {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final response = await dioHelper.delete(EndPoints.deleteAllNotifications);
        return GeneralResponse.fromJson(response.data);
      },
    );
  }

  @override
  Future<Either<dynamic, OrdersResponse>> getAllOrders([OrderStatus? state]) {
    return responseHandling<OrdersResponse>(
      onSuccess: () async {
        final response = await dioHelper.get(
          EndPoints.getAllOrders,
          queryParams: {if (state != null) 'filter[status]': state.name},
        );
        return OrdersResponse.fromJson(response.data);
      },
    );
  }

  @override
  Future<Either<dynamic, OrderByIdResponse>> getOrderById(String id) {
    return responseHandling<OrderByIdResponse>(
      onSuccess: () async {
        final response = await dioHelper.get(EndPoints.getOrderById(id));
        return OrderByIdResponse.fromJson(response.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> acceptRejectOrder(String id, bool accept) {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final response = await dioHelper.put(EndPoints.acceptRejectOrder(id), data: {'accept': accept ? '1' : '0'});
        return GeneralResponse.fromJson(response.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> updateStatus(String id, OrderStatus status) {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final response = await dioHelper.post(EndPoints.updateStatus(id), data: {'status': status.name});
        return GeneralResponse.fromJson(response.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> reportProblem(String id, String problem) {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final response = await dioHelper.post(EndPoints.reportProblem(id), data: {'problem': problem});
        return GeneralResponse.fromJson(response.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> changeLang(String lang) {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final response = await dioHelper.post('change-lang/$lang');
        return GeneralResponse.fromJson(response.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> changeNotificationStata() {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final response = await dioHelper.post('change-status');
        return GeneralResponse.fromJson(response.data);
      },
    );
  }
}
