part of 'repository_imports.dart';

class RepoImpl extends Repository {
  final DioHelper dioHelper;

  RepoImpl(this.dioHelper);

  @override
  Future<Either<dynamic, LoginResponse>> login(
      {required String phone, required String password}) async {
    return responseHandling<LoginResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.login,
          data: FormData.fromMap({
            'phone': phone,
            'password': password,
            'device_token': fcmToken,
          }),
        );
        return LoginResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, LoginResponse>> register({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
    required String regionId,
    required String cityId,
    required String districtId,
    required String gender,
  }) async {
    return responseHandling<LoginResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.register,
          data: FormData.fromMap({
            'full_name': fullName,
            'email': email,
            'phone': phone,
            'password': password,
            'password_confirmation': confirmPassword,
            'region_id': regionId,
            'city_id': cityId,
            'district_id': districtId,
            'gender': gender,
            'device_token': fcmToken,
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
  Future<Either<dynamic, LoginResponse>> resendOtpWithoutToken(
      {required String phone}) {
    return responseHandling<LoginResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.resendOtp,
          data: FormData.fromMap({
            'country_code': '+966',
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
          data: FormData.fromMap(
              {'password': password, 'password_confirmation': confirmPassword}),
        );
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, LoginResponse>> verifyOtp(String phone, String otp) {
    return responseHandling<LoginResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.verifyAccount,
          data: FormData.fromMap({'phone': phone, 'code': otp}),
        );
        return LoginResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, UserData>> getUserProfile() {
    return responseHandling<UserData>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.profile);
        return UserData.fromJson(f.data['data']);
      },
    );
  }

  @override
  Future<Either<dynamic, ProviderData>> getProviderProfile() {
    return responseHandling<ProviderData>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.profile);
        return ProviderData.fromJson(f.data['data']);
      },
    );
  }

  @override
  Future<Either<dynamic, UserData>> editProfile({
    required String fullName,
    required String phone,
    required String email,
    required String gender,
    required String countryId,
    required String regionId,
    required String cityId,
    required String districtId,
  }) {
    return responseHandling<UserData>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.profile,
          data: {
            'full_name': fullName,
            'email': email,
            'phone': phone,
            'country_id': countryId,
            'region_id': regionId,
            'city_id': cityId,
            'district_id': districtId,
            'gender': gender
          },
        );
        return UserData.fromJson(f.data['data']);
      },
    );
  }

  @override
  Future<Either<dynamic, CountriesModel>> getCountries() async {
    return responseHandling<CountriesModel>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.countries);
        return CountriesModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, RegionsModel>> getRegionsByCountryId(
      int countryId) async {
    return responseHandling<RegionsModel>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.regions(countryId));
        return RegionsModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, CitiesModel>> getCitiesByRegionId(int regionId) async {
    return responseHandling<CitiesModel>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.cities(regionId));
        return CitiesModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, CitiesModel>> getDistrictsByCityId(int cityId) async {
    return responseHandling<CitiesModel>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.districts(cityId));
        return CitiesModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> sendVerifyCode(String phone) async {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper
            .post(EndPoints.verifyEmailCode, data: {'phone': phone});
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, LoginResponse>> verifyCode(
      String phone, String code) async {
    return responseHandling<LoginResponse>(
      onSuccess: () async {
        final f = await dioHelper
            .post(EndPoints.verifyCode, data: {'phone': phone, 'code': code});
        return LoginResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> resetPasswordCode(
      String phone) async {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper
            .post(EndPoints.resetPasswordCode, data: {'phone': phone});
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, SliderResponse>> getHomeSlider() async {
    return responseHandling<SliderResponse>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.slider);
        return SliderResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, FavoritesResponse>> getFavorites() async {
    return responseHandling<FavoritesResponse>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.favorites);
        return FavoritesResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, FamiliesResponse>> getHomeFamilies({
    String? name,
    String? regionId,
    String? cityId,
    String? categoryId,
  }) async {
    return responseHandling<FamiliesResponse>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.families, queryParams: {
          if (name != null) 'q': name,
          if (regionId != null) 'filter[region]': regionId,
          if (cityId != null) 'filter[city]': cityId,
          if (categoryId != null) 'filter[category]': categoryId,
        });
        return FamiliesResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, CategoriesResponse>> getHomeCategories() async {
    return responseHandling<CategoriesResponse>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.categories);
        return CategoriesResponse.fromJson(f.data);
      },
    );
  }

  Future<Either<dynamic, ProductsResponse>> getMealsProductProvider() async {
    return responseHandling<ProductsResponse>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.meals);
        return ProductsResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, ProductsResponse>> getHomeProducts({
    String? category,
    String? name,
    String? region,
    String? city,
    String? categoryId,
  }) async {
    return responseHandling<ProductsResponse>(
      onSuccess: () async {
        final f = await dioHelper.get(
          EndPoints.meals,
          queryParams: {
            if (category != null) 'filter[category]': category,
            if (name != null) 'filter[name]': name,
            if (region != null) 'filter[region]': region,
            if (city != null) 'filter[city]': city,
            'q': name,
            'filter[category]': categoryId,
          },
        );
        return ProductsResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, FamiliesDetailsResponse>> getFamilyDetails(String id) {
    return responseHandling<FamiliesDetailsResponse>(
      onSuccess: () async {
        final f = await dioHelper.get('${EndPoints.families}/$id');
        return FamiliesDetailsResponse.fromJson(f.data);
      },
    );
  }

  ///
  @override
  Future<Either<dynamic, GeneralResponse>> toggleFavoriteFamilies(
      String id) async {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(EndPoints.toggleFavoriteFamilies(id));
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  // @override
  // Future<Either<dynamic, CategoriesResponse>> getHomeCategoriesId(String id) async {
  //   return responseHandling<CategoriesResponse>(
  //     onSuccess: () async {
  //       final f = await dioHelper.get('${EndPoints.categories}$id');
  //       return CategoriesResponse.fromJson(f.data);
  //     },
  //   );
  // }

  // @override
  // Future<Either<dynamic, ContentResponse>> getStaticPages(dynamic value) {
  //   return responseHandling<ContentResponse>(
  //     onSuccess: () async {
  //       final f = await dioHelper.get('/api/pages/$value');
  //       return ContentResponse.fromJson(f.data);
  //     },
  //   );
  // }

  @override
  Future<Either<dynamic, SettingsResponse>> getSetting([SettingsStatus? page]) {
    return responseHandling<SettingsResponse>(
      onSuccess: () async {
        final f = await dioHelper.get(
          EndPoints.settings,
          queryParams: {if (page != null) 'page': page.name},
        );
        return SettingsResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, FaqsResponse>> getFaqs() {
    return responseHandling<FaqsResponse>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.faqs);
        return FaqsResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> toggleNotifications() {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(EndPoints.toggleNotifications,
            data: {'device_token': fcmToken});
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> contactUs(
      {required String subject,
      required String type,
      required String message}) {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.contactUs,
          data: FormData.fromMap({
            'subject': subject,
            'type': type,
            'message': message,
            'name': UserPreferencesHelper()
                    .getUserPreference()
                    ?.user
                    ?.fullName ??
                UserPreferencesHelper().getUserPreference()?.provider?.fullName,
            'email': UserPreferencesHelper().getUserPreference()?.user?.email ??
                UserPreferencesHelper().getUserPreference()?.provider?.email,
            'phone': UserPreferencesHelper().getUserPreference()?.user?.phone ??
                UserPreferencesHelper().getUserPreference()?.provider?.phone,
          }),
        );
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GetAllMessageResponse>> getAllChats() {
    return responseHandling<GetAllMessageResponse>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.chats);
        return GetAllMessageResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, ShowChatResponse>> showShat(String id) {
    return responseHandling<ShowChatResponse>(
      onSuccess: () async {
        final f = await dioHelper.get('${EndPoints.chats}/$id');
        return ShowChatResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, SendMessageResponse>> sendMessage(
      {required String message, required String familyId}) {
    return responseHandling<SendMessageResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.sendChat,
          queryParams: {
            if (di<CacheHelper>().get(CachingKey.userType) ==
                UserType.provider.name)
              'user': familyId
            else
              'family': familyId,
          },
          data: {'message': message},
        );
        return SendMessageResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, LoginResponse>> verifyResetPassword(
      String phone, String otp) async {
    return responseHandling<LoginResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          'https://shahia.code7x.com/user/verify-reset-code',
          data: FormData.fromMap({'phone': phone, 'code': otp}),
        );
        return LoginResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, VerifyResetPasswordModelProvider>>
      providerVerifyResetPassword(
          {required String phone, required String otp}) async {
    return responseHandling<VerifyResetPasswordModelProvider>(
      onSuccess: () async {
        final f = await dioHelper.post(
          'https://shahia.code7x.com/provider/verify-reset-code',
          data: FormData.fromMap({'phone': phone, 'code': otp}),
        );
        return VerifyResetPasswordModelProvider.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> resetForgotPassword(
      {required String phone}) async {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.forgotPassword,
          data: FormData.fromMap({
            'phone': phone,
          }),
        );
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, ProviderVerifyAccountModel>> providerVerifyAccount(
      {required String phone, required String otp}) async {
    return responseHandling<ProviderVerifyAccountModel>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.verifyAccount,
          data: {'phone': phone, 'code': otp},
        );
        return ProviderVerifyAccountModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> providerRequestNewCode({
    required String phone,
  }) async {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.requestNewCode,
          data: {'phone': phone},
        );
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> providerChangePassword({
    required final String currentPassword,
    required final String password,
    required final String confirmPassword,
  }) async {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.changePassword,
          data: {
            'current_password': currentPassword,
            'password': password,
            'password_confirmation': confirmPassword,
          },
        );
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, RegisterProviderModel>> registerProvider({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String passwordConfirmation,
    required String name,
    required String description,
    required int regionId,
    required int cityId,
    required int districtId,
    required File? image,
    required File? license,
    required List<File> gallery,
    required double latitude,
    required double longitude,
    required List<int> categories,
  }) async {
    FormData formData = FormData.fromMap({
      'full_name': fullName,
      'email': email,
      'phone': phone,
      'password': password,
      'password_confirmation': passwordConfirmation,
      'name': name,
      'description': description,
      'region_id': regionId,
      'city_id': cityId,
      'district_id': districtId,
      'categories[]': categories,
      'latitude': latitude,
      'device_token': fcmToken,
      'longitude': longitude,
      'image': image != null
          ? await MultipartFile.fromFile(image.path,
              filename: image.path.split('/').last)
          : null,
      'license': license != null
          ? await MultipartFile.fromFile(license.path,
              filename: license.path.split('/').last)
          : null,
      'gallery[]': gallery.isNotEmpty
          ? await Future.wait(gallery.map((file) async =>
              await MultipartFile.fromFile(file.path,
                  filename: file.path.split('/').last)))
          : [],
    });

    return responseHandling<RegisterProviderModel>(
      onSuccess: () async {
        final f = await dioHelper.post(EndPoints.register, data: formData);
        return RegisterProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, UpdateProviderModel>> updateProviderProfile({
    required String fullName,
    required String email,
    required String phone,
    required String name,
    required String description,
    required int regionId,
    required int cityId,
    required File? image,
    required File? license,
    required List<File> gallery,
    required double latitude,
    required double longitude,
    required String categories,
  }) async {
    return responseHandling<UpdateProviderModel>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.profile,
          data: {
            'full_name': fullName,
            'email': email,
            'phone': phone,
            'name': name,
            'description': description,
            'region_id': regionId,
            'city_id': cityId,
            'categories[]': categories,
            'image': image != null
                ? await MultipartFile.fromFile(image.path,
                    filename: image.path.split('/').last)
                : null,
            'gallery[]': gallery.isNotEmpty
                ? await Future.wait(gallery.map((file) async =>
                    await MultipartFile.fromFile(file.path,
                        filename: file.path.split('/').last)))
                : [],
            'license': license != null
                ? await MultipartFile.fromFile(license.path,
                    filename: license.path.split('/').last)
                : null,
            'latitude': latitude,
            'longitude': longitude,
          },
        );
        return UpdateProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, ShowOneMealsProviderModel>> showOneMeals(
      int id) async {
    return responseHandling<ShowOneMealsProviderModel>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.showOneMeals(id));
        return ShowOneMealsProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, CategoryProviderModel>> getCategories() async {
    return responseHandling<CategoryProviderModel>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.categories);
        return CategoryProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, CategoryProviderModel>> getGlobalCategories() async {
    return responseHandling<CategoryProviderModel>(
      onSuccess: () async {
        final f =
            await dioHelper.get('https://shahia.code7x.com/api/categories');
        return CategoryProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GetRegionsProviderModel>> getRegion() async {
    return responseHandling<GetRegionsProviderModel>(
      onSuccess: () async {
        final f = await dioHelper.get('api/regions');
        return GetRegionsProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GetRegionsProviderModel>> getCity() async {
    return responseHandling<GetRegionsProviderModel>(
      onSuccess: () async {
        final f = await dioHelper.get('api/cities');
        return GetRegionsProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GetRegionsProviderModel>> getDistrict() async {
    return responseHandling<GetRegionsProviderModel>(
      onSuccess: () async {
        final f = await dioHelper.get('api/districts');
        return GetRegionsProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, AddMealsProviderModel>> updateMeals(
      int id, FormData formData) async {
    return responseHandling<AddMealsProviderModel>(
      onSuccess: () async {
        final f = await dioHelper.post(
          '${EndPoints.meals}/$id?_method=PUT',
          data: formData,
        );
        return AddMealsProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, AddMealsProviderModel>> addMeals({
    required int categoryId,
    required String name,
    required int price,
    required String description,
    required File? imageFile,
  }) async {
    final formData = FormData.fromMap({
      'category_id': categoryId,
      'name': name,
      'price': price,
      'description': description,
      'image': imageFile != null
          ? await MultipartFile.fromFile(
              imageFile.path,
              filename: imageFile.path.split('/').last,
            )
          : null,
    });

    return responseHandling<AddMealsProviderModel>(
      onSuccess: () async {
        final f = await dioHelper.post(EndPoints.meals, data: formData);
        return AddMealsProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, DeleteOneMealsProviderModel>> deleteOneMeals(
      int id) async {
    return responseHandling<DeleteOneMealsProviderModel>(
      onSuccess: () async {
        final f = await dioHelper.delete(EndPoints.deleteOneMeals(id));
        return DeleteOneMealsProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GetCategoryProviderModel>> getCategory() async {
    return responseHandling<GetCategoryProviderModel>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.categories);
        return GetCategoryProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, StatisticsProviderModel>> getStatistics() async {
    return responseHandling<StatisticsProviderModel>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.statistics);
        return StatisticsProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> sendFamilyToggle() async {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(EndPoints.familyToggle);
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, NotificationResponse>> getAllNotification() async {
    return responseHandling<NotificationResponse>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.notifications);
        return NotificationResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> readAllNotification() async {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(EndPoints.notificationsReadAll);
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  // @override
  // Future<Either<dynamic, GeneralResponse>> readOneNotification(String id) async {
  //   return responseHandling<GeneralResponse>(
  //     onSuccess: () async {
  //       final f = await dioHelper.post(EndPoints.readOneNotification(id));
  //       return GeneralResponse.fromJson(f.data);
  //     },
  //   );
  // }

  @override
  Future<Either<dynamic, CommissionBankModel>> sendCommissionBank({
    required String name,
    required String email,
    required String phone,
    required String amountSold,
    required String amountDue,
    required File? imageFile,
  }) async {
    final formData = FormData.fromMap({
      'name': name,
      'email': email,
      'phone': phone,
      'amount_sold': amountSold,
      'amount_due': amountDue,
      if (imageFile != null)
        'image': await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.path.split('/').last,
        ),
    });
    return responseHandling<CommissionBankModel>(
      onSuccess: () async {
        final f =
            await dioHelper.post(EndPoints.bankCommission, data: formData);
        return CommissionBankModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, AmountProviderModel>> sendAmount(
      String amountSold) async {
    return responseHandling<AmountProviderModel>(
      onSuccess: () async {
        final f = await dioHelper.post(EndPoints.amount,
            data: FormData.fromMap({'amount_sold': amountSold}));
        return AmountProviderModel.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, CommissionAllModel>> getAllCommission() async {
    return responseHandling<CommissionAllModel>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.commissions);
        return CommissionAllModel.fromJson(f.data);
      },
    );
  }
}
