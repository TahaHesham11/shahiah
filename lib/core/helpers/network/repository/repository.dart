part of 'repository_imports.dart';

abstract class Repository {
  Future<Either<dynamic, LoginResponse>> login(
      {required String phone, required String password});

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
  });

  Future<Either<dynamic, GeneralResponse>> logout();

  Future<Either<dynamic, GeneralResponse>> deleteAccount();

  Future<Either<dynamic, GeneralResponse>> resentOtp({required String phone});

  Future<Either<dynamic, LoginResponse>> resendOtpWithoutToken(
      {required String phone});

  Future<Either<dynamic, LoginResponse>> verifyOtp(String phone, String otp);

  Future<Either<dynamic, LoginResponse>> verifyResetPassword(
      String phone, String otp);

  Future<Either<dynamic, UserData>> getUserProfile();

  Future<Either<dynamic, ProviderData>> getProviderProfile();

  Future<Either<dynamic, UserData>> editProfile({
    required String fullName,
    required String phone,
    required String email,
    required String gender,
    required String countryId,
    required String regionId,
    required String cityId,
    required String districtId,
  });

  Future<Either<dynamic, GeneralResponse>> resetForgotPassword(
      {required String phone});
  Future<Either<dynamic, ProductsResponse>> getMealsProductProvider();

  Future<Either<dynamic, GeneralResponse>> resetPassword(
      {required String password, required String confirmPassword});

  Future<Either<dynamic, GeneralResponse>> resetPasswordCode(String phone);

  Future<Either<dynamic, CountriesModel>> getCountries();

  Future<Either<dynamic, RegionsModel>> getRegionsByCountryId(int countryId);

  Future<Either<dynamic, CitiesModel>> getCitiesByRegionId(int regionId);

  Future<Either<dynamic, CitiesModel>> getDistrictsByCityId(int cityId);

  Future<Either<dynamic, GeneralResponse>> sendVerifyCode(String phone);

  Future<Either<dynamic, LoginResponse>> verifyCode(String phone, String code);

  /// home
  Future<Either<dynamic, SliderResponse>> getHomeSlider();

  Future<Either<dynamic, FavoritesResponse>> getFavorites();

  Future<Either<dynamic, FamiliesResponse>> getHomeFamilies({
    String? name,
    String? regionId,
    String? cityId,
    String? categoryId,
  });

  Future<Either<dynamic, CategoriesResponse>> getHomeCategories();

  Future<Either<dynamic, ProductsResponse>> getHomeProducts({
    String? category,
    String? name,
    String? region,
    String? city,
    String? categoryId,
  });

  Future<Either<dynamic, FamiliesDetailsResponse>> getFamilyDetails(String id);

  // Future<Either<dynamic, CategoriesResponse>> getHomeCategoriesId(String id);
  Future<Either<dynamic, GeneralResponse>> toggleFavoriteFamilies(String id);

  Future<Either<dynamic, SettingsResponse>> getSetting([SettingsStatus? page]);

  // Future<Either<dynamic, ContentResponse>> getStaticPages(dynamic value);

  Future<Either<dynamic, FaqsResponse>> getFaqs();

  Future<Either<dynamic, GeneralResponse>> toggleNotifications();

  Future<Either<dynamic, GeneralResponse>> contactUs(
      {required String subject, required String type, required String message});

  Future<Either<dynamic, SendMessageResponse>> sendMessage(
      {required String message, required String familyId});

  Future<Either<dynamic, GetAllMessageResponse>> getAllChats();

  Future<Either<dynamic, ShowChatResponse>> showShat(String id);

  Future<Either<dynamic, VerifyResetPasswordModelProvider>>
      providerVerifyResetPassword({required String phone, required String otp});

  Future<Either<dynamic, ProviderVerifyAccountModel>> providerVerifyAccount(
      {required String phone, required String otp});

  Future<Either<dynamic, GeneralResponse>> providerRequestNewCode(
      {required String phone});

  Future<Either<dynamic, GeneralResponse>> providerChangePassword({
    required final String currentPassword,
    required final String password,
    required final String confirmPassword,
  });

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
  });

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
  });

  Future<Either<dynamic, ShowOneMealsProviderModel>> showOneMeals(int id);

  Future<Either<dynamic, CategoryProviderModel>> getCategories();

  Future<Either<dynamic, CategoryProviderModel>> getGlobalCategories();

  Future<Either<dynamic, GetRegionsProviderModel>> getRegion();

  Future<Either<dynamic, GetRegionsProviderModel>> getCity();

  Future<Either<dynamic, GetRegionsProviderModel>> getDistrict();

  Future<Either<dynamic, AddMealsProviderModel>> updateMeals(
      int id, FormData formData);

  Future<Either<dynamic, AddMealsProviderModel>> addMeals({
    required int categoryId,
    required String name,
    required int price,
    required String description,
    required File? imageFile,
  });

  Future<Either<dynamic, DeleteOneMealsProviderModel>> deleteOneMeals(int id);

  Future<Either<dynamic, GetCategoryProviderModel>> getCategory();

  Future<Either<dynamic, StatisticsProviderModel>> getStatistics();

  Future<Either<dynamic, GeneralResponse>> sendFamilyToggle();

  Future<Either<dynamic, NotificationResponse>> getAllNotification();

  Future<Either<dynamic, GeneralResponse>> readAllNotification();

  // Future<Either<dynamic, GeneralResponse>> readOneNotification(String id);

  Future<Either<dynamic, CommissionBankModel>> sendCommissionBank({
    required String name,
    required String email,
    required String phone,
    required String amountSold,
    required String amountDue,
    required File? imageFile,
  });

  Future<Either<dynamic, AmountProviderModel>> sendAmount(String amountSold);

  Future<Either<dynamic, CommissionAllModel>> getAllCommission();
}
