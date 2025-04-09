part of 'repository_imports.dart';

class RepoImpl extends Repository {
  final DioHelper dioHelper;

  RepoImpl(this.dioHelper);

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
  Future<Either<dynamic, LoginResponse>> resendOtpWithoutToken({required String phone}) {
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
  Future<Either<dynamic, UserData>> profile() {
    return responseHandling<UserData>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.profile);
        return UserData.fromJson(f.data['data']);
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
  Future<Either<dynamic, RegionsModel>> getRegionsByCountryId(int countryId) async {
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
        final f = await dioHelper.post(EndPoints.verifyEmailCode, data: {'phone': phone});
        return GeneralResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, LoginResponse>> verifyCode(String phone, String code) async {
    return responseHandling<LoginResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(EndPoints.verifyCode, data: {'phone': phone, 'code': code});
        return LoginResponse.fromJson(f.data);
      },
    );
  }

  @override
  Future<Either<dynamic, GeneralResponse>> resetPasswordCode(String phone) async {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(EndPoints.resetPasswordCode, data: {'phone': phone});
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
  Future<Either<dynamic, FamiliesResponse>> getHomeFamilies() async {
    return responseHandling<FamiliesResponse>(
      onSuccess: () async {
        final f = await dioHelper.get(EndPoints.families);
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

  @override
  Future<Either<dynamic, ProductsResponse>> getHomeProducts({
    String? category,
    String? name,
    String? region,
    String? city,
  }) async {
    return responseHandling<ProductsResponse>(
      onSuccess: () async {
        final f = await dioHelper.get(
          EndPoints.meals,
          queryParams: {
            if (category != null) 'filter[category]': category,
            if (name != null) 'filter[name': name,
            if (region != null) 'filter[region]': region,
            if (city != null) 'filter[city]': city,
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
  Future<Either<dynamic, GeneralResponse>> toggleFavoriteFamilies(String id) async {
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

  @override
  Future<Either<dynamic, ContentResponse>> getStaticPages(int value) {
    return responseHandling<ContentResponse>(
      onSuccess: () async {
        final f = await dioHelper.get('/pages/$value');
        return ContentResponse.fromJson(f.data);
      },
    );
  }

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
  Future<Either<dynamic, GeneralResponse>> contactUs(
      {required String subject, required String type, required String message}) {
    return responseHandling<GeneralResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.contactUs,
          data: FormData.fromMap({
            'subject': subject,
            'type': type,
            'message': message,
            'name': UserPreferencesHelper().getUserPreference()?.user?.fullName,
            'email': UserPreferencesHelper().getUserPreference()?.user?.email,
            'phone': UserPreferencesHelper().getUserPreference()?.user?.phone,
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
  Future<Either<dynamic, SendMessageResponse>> sendMessage({required String message, required String familyId}) {
    return responseHandling<SendMessageResponse>(
      onSuccess: () async {
        final f = await dioHelper.post(
          EndPoints.sendChat,
          queryParams: {'family': familyId},
          data: {'message': message},
        );
        return SendMessageResponse.fromJson(f.data);
      },
    );
  }
}
