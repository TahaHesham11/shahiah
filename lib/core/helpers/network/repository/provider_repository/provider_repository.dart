part of '../repository_imports.dart';

abstract class UserRepository {
  Future<Either<String, ProviderLoginModel>> providerLogin({required String phone, required String password});

  Future<Either<String, ResetPasswordCodeModelProvider>> providerResetPasswordCode({required String phone});

  Future<Either<String, VerifyResetPasswordModelProvider>> providerVerifyResetPassword(
      {required String phone, required String otp});

  Future<Either<String, ProviderVerifyAccountModel>> providerVerifyAccount(
      {required String phone, required String otp});

  Future<Either<String, RequestNewCodeModelProvider>> providerRequestNewCode({required String phone});

  Future<Either<String, ResetPasswordModelProvider>> providerResetPassword(
      {required String password, required String confirmPassword});

  Future<Either<String, LogoutProviderModel>> providerLogout();

  Future<Either<String, ChangePasswordProviderModel>> providerChangePassword({
    required final String currentPassword,
    required final String password,
    required final String confirmPassword,
  });

  Future<Either<String, RegisterProviderModel>> register({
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

  Future<Either<String, GetProfileProviderModel>> getUserProfile();

  Future<Either<String, UpdateProviderModel>> updateProfile({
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
    required List<int>? categories,
  });

  Future<Either<String, GetSettingProviderModel>> getSetting();

  Future<Either<String, QuestionProviderModel>> getQuestion();

  Future<Either<String, SendContactUseProviderModel>> sendContactUs({
    required String type,
    required String message,
    required String subject,
  });

  Future<Either<String, GetAllMealsProviderModel>> getAllMeals({String? name, int? categoryId});

  Future<Either<String, ShowOneMealsProviderModel>> showOneMeals({required int id});

  Future<Either<String, CategoryProviderModel>> getCategories();

  Future<Either<String, GetRegionsProviderModel>> getRegion();

  Future<Either<String, GetCityProviderModel>> getCity();

  Future<Either<String, GetDistrictProviderModel>> getDistrict();

  Future<Either<String, AddMealsProviderModel>> updateMeals({
    required int id,
    required FormData formData,
  });

  Future<Either<String, AddMealsProviderModel>> addMeals({
    required int categoryId,
    required String name,
    required int price,
    required String description,
    required File? imageFile,
  });

  Future<Either<String, DeleteOneMealsProviderModel>> deleteOneMeals({required int id});

  Future<Either<String, GetCategoryProviderModel>> getCategory();

  Future<Either<String, StatisticsProviderModel>> getStatistics();

  Future<Either<String, SendFamilyToggleProviderModel>> sendFamilyToggle();

  Future<Either<String, GetAllNotificationProviderModel>> getAllNotification();

  Future<Either<String, ReadAllNotificationProviderModel>> readAllNotification();

  Future<Either<String, ReadAllNotificationProviderModel>> readOneNotification({
    required String id,
  });

  Future<Either<String, GetAllChatsProviderModel>> getAllChat();

  Future<Either<String, GetOneChatsProviderModel>> getOneChat({required int id});

  Future<Either<String, SendMessageProviderModel>> sendMessage({required int userId, required String message});

  Future<Either<String, CommissionBankModel>> sendCommissionBank({
    required String name,
    required String email,
    required String phone,
    required String amountSold,
    required String amountDue,
    required File? imageFile,
  });

  Future<Either<String, AmountProviderModel>> sendAmount({required String amountSold});

  Future<Either<String, CommissionAllModel>> getAllCommission();
}
