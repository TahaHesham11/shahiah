part of 'repository_imports.dart';

abstract class Repository {
  Future<Either<dynamic, LoginResponse>> login({required String phone, required String password});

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

  Future<Either<dynamic, LoginResponse>> resendOtpWithoutToken({required String phone});

  Future<Either<dynamic, LoginResponse>> verifyOtp(String phone, String otp);

  Future<Either<dynamic, UserData>> profile();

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

  Future<Either<dynamic, GeneralResponse>> resetPassword({required String password, required String confirmPassword});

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

  Future<Either<dynamic, FamiliesResponse>> getHomeFamilies();

  Future<Either<dynamic, CategoriesResponse>> getHomeCategories();

  Future<Either<dynamic, ProductsResponse>> getHomeProducts(
      {String? category, String? name, String? region, String? city});

  Future<Either<dynamic, FamiliesDetailsResponse>> getFamilyDetails(String id);

  // Future<Either<dynamic, CategoriesResponse>> getHomeCategoriesId(String id);
  Future<Either<dynamic, GeneralResponse>> toggleFavoriteFamilies(String id);

  Future<Either<dynamic, SettingsResponse>> getSetting([SettingsStatus? page]);

  Future<Either<dynamic, ContentResponse>> getStaticPages(int value);

  Future<Either<dynamic, FaqsResponse>> getFaqs();

  Future<Either<dynamic, GeneralResponse>> contactUs(
      {required String subject, required String type, required String message});

  Future<Either<dynamic, SendMessageResponse>> sendMessage({required String message, required String familyId});

  Future<Either<dynamic, GetAllMessageResponse>> getAllChats();

  Future<Either<dynamic, ShowChatResponse>> showShat(String id);
}
