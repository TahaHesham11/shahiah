part of '../repository_imports.dart';

class UserRepositoryImpl extends UserRepository {
  final DioHelper dioHelper;
  UserRepositoryImpl(this.dioHelper);

  @override
  Future<Either<String, ProviderLoginModel>> providerLogin({required String phone, required String password}) async {
    try {
      final response = await dioHelper.post(
        ConstantApi.login,
        data: {
          'phone': phone,
          'password': password,
          'device_token': fcmToken,
        },
      );
      final user = ProviderLoginModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, ResetPasswordCodeModelProvider>> providerResetPasswordCode({required String phone}) async {
    try {
      final response = await dioHelper.post(
        ConstantApi.forgotPassword,
        data: {'phone': phone},
      );
      final user = ResetPasswordCodeModelProvider.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, VerifyResetPasswordModelProvider>> providerVerifyResetPassword({
    required String phone,
    required String otp,
  }) async {
    try {
      final response = await dioHelper.post(
        ConstantApi.verifyResetPassword,
        data: {
          'phone': phone,
          'code': otp,
        },
      );
      final user = VerifyResetPasswordModelProvider.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, ProviderVerifyAccountModel>> providerVerifyAccount({
    required String phone,
    required String otp,
  }) async {
    try {
      final response = await dioHelper.post(
        ConstantApi.verifyAccount,
        data: {
          'phone': phone,
          'code': otp,
        },
      );
      final user = ProviderVerifyAccountModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, RequestNewCodeModelProvider>> providerRequestNewCode({
    required String phone,
  }) async {
    try {
      final response = await dioHelper.post(
        ConstantApi.requestNewCode,
        data: {
          'phone': phone,
        },
      );
      final user = RequestNewCodeModelProvider.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, ResetPasswordModelProvider>> providerResetPassword({
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await dioHelper.post(
        ConstantApi.resetPassword,
        data: {
          'password': password,
          'password_confirmation': confirmPassword,
        },
      );
      final user = ResetPasswordModelProvider.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, LogoutProviderModel>> providerLogout() async {
    try {
      final response = await dioHelper.post(
        ConstantApi.logout,
      );
      final user = LogoutProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, ChangePasswordProviderModel>> providerChangePassword({
    required final String currentPassword,
    required final String password,
    required final String confirmPassword,
  }) async {
    try {
      final response = await dioHelper.post(ConstantApi.changePassword, data: {
        'current_password': currentPassword,
        'password': password,
        'password_confirmation': confirmPassword,
      });
      final user = ChangePasswordProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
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
  }) async {
    try {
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
        'image': image != null ? await MultipartFile.fromFile(image.path, filename: image.path.split('/').last) : null,
        'license':
            license != null ? await MultipartFile.fromFile(license.path, filename: license.path.split('/').last) : null,
        'gallery[]': gallery.isNotEmpty
            ? await Future.wait(gallery
                .map((file) async => await MultipartFile.fromFile(file.path, filename: file.path.split('/').last)))
            : [],
      });

      final response = await dioHelper.post(
        ConstantApi.register,
        data: formData,
      );

      final user = RegisterProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    } catch (e) {
      return Left('An unexpected error occurred: $e');
    }
  }

  @override
  Future<Either<String, GetProfileProviderModel>> getUserProfile() async {
    try {
      final response = await dioHelper.get(ConstantApi.profile);
      final user = GetProfileProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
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
  }) async {
    try {
      final response = await dioHelper.post(
        ConstantApi.profile,
        data: {
          'full_name': fullName,
          'email': email,
          'phone': phone,
          'name': name,
          'description': description,
          'region_id': regionId,
          'city_id': cityId,
          'categories[]': categories,
          'image':
              image != null ? await MultipartFile.fromFile(image.path, filename: image.path.split('/').last) : null,
          'gallery[]': gallery.isNotEmpty
              ? await Future.wait(gallery
                  .map((file) async => await MultipartFile.fromFile(file.path, filename: file.path.split('/').last)))
              : [],
          'license': license != null
              ? await MultipartFile.fromFile(license.path, filename: license.path.split('/').last)
              : null,
          'latitude': latitude,
          'longitude': longitude,
        },
      );
      final user = UpdateProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    } catch (e) {
      return Left('An unexpected error occurred: $e');
    }
  }

  @override
  Future<Either<String, GetSettingProviderModel>> getSetting() async {
    try {
      final response = await dioHelper.get(
        'https://api.shahiah.com/api/settings',
      );
      final user = GetSettingProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, QuestionProviderModel>> getQuestion() async {
    try {
      final response = await dioHelper.get(
        'https://api.shahiah.com/api/faqs',
      );
      final user = QuestionProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, SendContactUseProviderModel>> sendContactUs({
    required String type,
    required String message,
    required String subject,
  }) async {
    try {
      final response = await dioHelper.post(ConstantApi.contactUs, queryParams: {
        'type': type,
        'message': message,
        'subject': subject,
      });
      final user = SendContactUseProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, GetAllMealsProviderModel>> getAllMeals({String? name, int? categoryId}) async {
    try {
      final response = await dioHelper.get(ConstantApi.meals, queryParams: {
        'q': name,
        'filter[category]': categoryId,
      });
      final user = GetAllMealsProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, ShowOneMealsProviderModel>> showOneMeals({required int id}) async {
    try {
      final response = await dioHelper.get(
        ConstantApi.showOneMeals(id),
      );
      final user = ShowOneMealsProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, CategoryProviderModel>> getCategories() async {
    try {
      final response = await dioHelper.get(
        'https://api.shahiah.com/api/categories',
      );
      final user = CategoryProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, GetRegionsProviderModel>> getRegion() async {
    try {
      final response = await dioHelper.get(
        'https://api.shahiah.com/api/regions',
      );
      final user = GetRegionsProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, GetCityProviderModel>> getCity() async {
    try {
      final response = await dioHelper.get(
        'https://api.shahiah.com/api/cities',
      );
      final user = GetCityProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, GetDistrictProviderModel>> getDistrict() async {
    try {
      final response = await dioHelper.get(
        'https://api.shahiah.com/api/districts',
      );
      final user = GetDistrictProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, AddMealsProviderModel>> updateMeals({
    required int id,
    required FormData formData,
  }) async {
    try {
      final response = await dioHelper.post(
        '${ConstantApi.meals}/$id?_method=PUT',
        data: formData,
      );

      final user = AddMealsProviderModel.fromJson(response.data);
      log(response.data);
      return Right(user);
    } on DioException catch (e) {
      if (e.response != null) {
        return Left(e.response!.data['message'] ?? 'Something went wrong, please try again');
      } else {
        return const Left('Something went wrong, please try again');
      }
    } catch (e) {
      return const Left('Something went wrong, please try again');
    }
  }

  @override
  Future<Either<String, AddMealsProviderModel>> addMeals({
    required int categoryId,
    required String name,
    required int price,
    required String description,
    required File? imageFile,
  }) async {
    try {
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

      final response = await dioHelper.post(
        ConstantApi.meals,
        data: formData,
      );

      final user = AddMealsProviderModel.fromJson(response.data);

      return Right(user);
    } on DioException catch (e) {
      if (e.response != null) {
        return Left(e.response!.data['message'] ?? 'Something went wrong, please try again');
      } else {
        return const Left('Something went wrong, please try again');
      }
    }
  }

  @override
  Future<Either<String, DeleteOneMealsProviderModel>> deleteOneMeals({required int id}) async {
    try {
      final response = await dioHelper.delete(
        ConstantApi.deleteOneMeals(id),
      );
      final user = DeleteOneMealsProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, GetCategoryProviderModel>> getCategory() async {
    try {
      final response = await dioHelper.get(
        ConstantApi.category,
      );
      final user = GetCategoryProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, StatisticsProviderModel>> getStatistics() async {
    try {
      final response = await dioHelper.get(
        ConstantApi.statistics,
      );
      final user = StatisticsProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, SendFamilyToggleProviderModel>> sendFamilyToggle() async {
    try {
      final response = await dioHelper.post(
        ConstantApi.familyToggle,
      );
      final user = SendFamilyToggleProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, GetAllNotificationProviderModel>> getAllNotification() async {
    try {
      final response = await dioHelper.get(
        ConstantApi.notifications,
      );
      final user = GetAllNotificationProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, ReadAllNotificationProviderModel>> readAllNotification() async {
    try {
      final response = await dioHelper.post(
        ConstantApi.notificationsReadAll,
      );
      final user = ReadAllNotificationProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, ReadAllNotificationProviderModel>> readOneNotification({
    required String id,
  }) async {
    try {
      final response = await dioHelper.post(ConstantApi.readOneNotification(id));
      final user = ReadAllNotificationProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, GetAllChatsProviderModel>> getAllChat() async {
    try {
      final response = await dioHelper.get(ConstantApi.chat);
      final user = GetAllChatsProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, GetOneChatsProviderModel>> getOneChat({required int id}) async {
    try {
      final response = await dioHelper.get(ConstantApi.oneChat(id));
      final user = GetOneChatsProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, SendMessageProviderModel>> sendMessage({required int userId, required String message}) async {
    try {
      final response = await dioHelper.post(ConstantApi.sendMessage, data: {
        'message': message,
      }, queryParams: {
        'user': userId,
      });
      final user = SendMessageProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  @override
  Future<Either<String, CommissionBankModel>> sendCommissionBank({
    required String name,
    required String email,
    required String phone,
    required String amountSold,
    required String amountDue,
    required File? imageFile,
  }) async {
    try {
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

      final response = await dioHelper.post(
        ConstantApi.bankCommission,
        data: formData,
      );

      final user = CommissionBankModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, AmountProviderModel>> sendAmount({
    required String amountSold,
  }) async {
    try {
      final formData = FormData.fromMap({
        'amount_sold': amountSold,
      });

      final response = await dioHelper.post(
        ConstantApi.amount,
        data: formData,
      );

      final user = AmountProviderModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, CommissionAllModel>> getAllCommission() async {
    try {
      final response = await dioHelper.get(ConstantApi.commissions);
      final user = CommissionAllModel.fromJson(response.data);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }
}
