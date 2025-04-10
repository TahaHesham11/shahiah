import 'dart:developer';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:shahiah/core/constants_api.dart';
import 'package:shahiah/features/data/date_source/errors/exceptions.dart';
import 'package:shahiah/features/data/models/provider/auth/change_password_provider_model.dart';
import 'package:shahiah/features/data/models/provider/auth/login_model_provider.dart';
import 'package:shahiah/features/data/models/provider/auth/register_provider_model.dart';
import 'package:shahiah/features/data/models/provider/chat/send_message_provider_model.dart';
import 'package:shahiah/features/data/models/provider/commission/all_commission_model.dart';
import 'package:shahiah/features/data/models/provider/commission/amount_model.dart';
import 'package:shahiah/features/data/models/provider/global/category_provider_model.dart';
import 'package:shahiah/features/data/models/provider/global/contact_us_provider_model.dart';
import 'package:shahiah/features/data/models/provider/global/get_city_provider_model.dart';
import 'package:shahiah/features/data/models/provider/global/get_district_provider_model.dart';
import 'package:shahiah/features/data/models/provider/global/get_regions_provider_model.dart';
import 'package:shahiah/features/data/models/provider/global/setting_provider_model.dart';
import 'package:shahiah/features/data/models/provider/meals/add_meals_provider_model.dart';
import 'package:shahiah/features/data/models/provider/meals/show_one_meal_provider_model.dart';
import 'package:shahiah/features/data/models/provider/notification/get_all_notification_provider_model.dart';
import 'package:shahiah/features/data/models/provider/profile/get_profile_model.dart';
import 'package:shahiah/features/data/models/provider/profile/statistics_model.dart';
import 'package:shahiah/features/data/models/provider/profile/update_provider_model.dart';

import '../../../core/di/di.dart';
import '../date_source/remote/api/api_consumer.dart';
import '../models/provider/auth/logout_provider_model.dart';
import '../models/provider/auth/request_vew_code_provider_model.dart';
import '../models/provider/auth/reset_password_code_model_provider.dart';
import '../models/provider/auth/reset_password_provider_model.dart';
import '../models/provider/auth/verifiy_account_provider_model.dart';
import '../models/provider/auth/verify_reset_password_model_provider.dart';
import '../models/provider/chat/get_all_chat_provider_model.dart';
import '../models/provider/chat/get_one_chat_provider_model.dart';
import '../models/provider/commission/commiosn_bank_model.dart';
import '../models/provider/global/question_provider_model.dart';
import '../models/provider/meals/delete_one_meals_provider_model.dart';
import '../models/provider/meals/get_all_meals_provider_model.dart';
import '../models/provider/meals/get_category_provider_model.dart';
import '../models/provider/notification/read_all_notfifcation_provider_model.dart';
import '../models/provider/profile/toggle_family_provider_model.dart';

class UserRepository {
  final ApiConsumer api;

  UserRepository({required this.api});

  Future<Either<String, ProviderLoginModel>> providerLogin({required String phone, required String password}) async {
    try {
      final response = await api.post(
        ConstantApi.login,
        data: {
          "phone": phone,
          "password": password,
          'device_token': fcmToken,
        },
      );
      final user = ProviderLoginModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, ResetPasswordCodeModelProvider>> providerResetPasswordCode({required String phone}) async {
    try {
      final response = await api.post(
        ConstantApi.forgotPassword,
        data: {"phone": phone},
      );
      final user = ResetPasswordCodeModelProvider.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, VerifyResetPasswordModelProvider>> providerVerifyResetPassword({
    required String phone,
    required String otp,
  }) async {
    try {
      final response = await api.post(
        ConstantApi.verifyResetPassword,
        data: {
          "phone": phone,
          "code": otp,
        },
      );
      final user = VerifyResetPasswordModelProvider.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, ProviderVerifyAccountModel>> providerVerifyAccount({
    required String phone,
    required String otp,
  }) async {
    try {
      final response = await api.post(
        ConstantApi.verifyAccount,
        data: {
          "phone": phone,
          "code": otp,
        },
      );
      final user = ProviderVerifyAccountModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, RequestNewCodeModelProvider>> providerRequestNewCode({
    required String phone,
  }) async {
    try {
      final response = await api.post(
        ConstantApi.requestNewCode,
        data: {
          "phone": phone,
        },
      );
      final user = RequestNewCodeModelProvider.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, ResetPasswordModelProvider>> providerResetPassword({
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await api.post(
        ConstantApi.resetPassword,
        data: {
          "password": password,
          "password_confirmation": confirmPassword,
        },
      );
      final user = ResetPasswordModelProvider.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, LogoutProviderModel>> providerLogout() async {
    try {
      final response = await api.post(
        ConstantApi.logout,
      );
      final user = LogoutProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, ChangePasswordProviderModel>> providerChangePassword({
    required final String currentPassword,
    required final String password,
    required final String confirmPassword,
  }) async {
    try {
      final response = await api.post(ConstantApi.changePassword, data: {
        "current_password": currentPassword,
        "password": password,
        "password_confirmation": confirmPassword,
      });
      final user = ChangePasswordProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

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

      final response = await api.post(
        ConstantApi.register,
        data: formData,
      );

      final user = RegisterProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    } catch (e) {
      return Left('An unexpected error occurred: $e');
    }
  }

  Future<Either<String, GetProfileProviderModel>> getUserProfile() async {
    try {
      final response = await api.get(ConstantApi.profile);
      final user = GetProfileProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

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
      final response = await api.post(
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
      final user = UpdateProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    } catch (e) {
      return Left('An unexpected error occurred: $e');
    }
  }

  Future<Either<String, GetSettingProviderModel>> getSetting() async {
    try {
      final response = await api.get(
        'https://api.shahiah.com/api/settings',
      );
      final user = GetSettingProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, QuestionProviderModel>> getQuestion() async {
    try {
      final response = await api.get(
        'https://api.shahiah.com/api/faqs',
      );
      final user = QuestionProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, SendContactUseProviderModel>> sendContactUs({
    required String type,
    required String message,
    required String subject,
  }) async {
    try {
      final response = await api.post(ConstantApi.contactUs, queryParameters: {
        "type": type,
        "message": message,
        "subject": subject,
      });
      final user = SendContactUseProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, GetAllMealsProviderModel>> getAllMeals({String? name, int? categoryId}) async {
    try {
      final response = await api.get(ConstantApi.meals, queryParameters: {
        "q": name,
        "filter[category]": categoryId,
      });
      final user = GetAllMealsProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, ShowOneMealsProviderModel>> showOneMeals({required int id}) async {
    try {
      final response = await api.get(
        ConstantApi.showOneMeals(id),
      );
      final user = ShowOneMealsProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, CategoryProviderModel>> getCategories() async {
    try {
      final response = await api.get(
        'https://api.shahiah.com/api/categories',
      );
      final user = CategoryProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, GetRegionsProviderModel>> getRegion() async {
    try {
      final response = await api.get(
        'https://api.shahiah.com/api/regions',
      );
      final user = GetRegionsProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, GetCityProviderModel>> getCity() async {
    try {
      final response = await api.get(
        'https://api.shahiah.com/api/cities',
      );
      final user = GetCityProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, GetDistrictProviderModel>> getDistrict() async {
    try {
      final response = await api.get(
        'https://api.shahiah.com/api/districts',
      );
      final user = GetDistrictProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, AddMealsProviderModel>> updateMeals({
    required int id,
    required FormData formData,
  }) async {
    try {
      final response = await api.post(
        '${ConstantApi.meals}/$id?_method=PUT',
        data: formData,
      );

      final user = AddMealsProviderModel.fromJson(response);
      log(response);
      return Right(user);
    } on DioException catch (e) {
      if (e.response != null) {
        return Left(e.response!.data['message'] ?? "Something went wrong, please try again");
      } else {
        return const Left("Something went wrong, please try again");
      }
    } catch (e) {
      return const Left("Something went wrong, please try again");
    }
  }

  Future<Either<String, AddMealsProviderModel>> addMeals({
    required int categoryId,
    required String name,
    required int price,
    required String description,
    required File? imageFile,
  }) async {
    try {
      final formData = FormData.fromMap({
        "category_id": categoryId,
        "name": name,
        "price": price,
        "description": description,
        "image": imageFile != null
            ? await MultipartFile.fromFile(
                imageFile.path,
                filename: imageFile.path.split('/').last,
              )
            : null,
      });

      final response = await api.post(
        ConstantApi.meals,
        data: formData,
      );

      final user = AddMealsProviderModel.fromJson(response);

      return Right(user);
    } on DioException catch (e) {
      if (e.response != null) {
        return Left(e.response!.data['message'] ?? "Something went wrong, please try again");
      } else {
        return const Left("Something went wrong, please try again");
      }
    }
  }

  Future<Either<String, DeleteOneMealsProviderModel>> deleteOneMeals({required int id}) async {
    try {
      final response = await api.delete(
        ConstantApi.deleteOneMeals(id),
      );
      final user = DeleteOneMealsProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, GetCategoryProviderModel>> getCategory() async {
    try {
      final response = await api.get(
        ConstantApi.category,
      );
      final user = GetCategoryProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, StatisticsProviderModel>> getStatistics() async {
    try {
      final response = await api.get(
        ConstantApi.statistics,
      );
      final user = StatisticsProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, SendFamilyToggleProviderModel>> sendFamilyToggle() async {
    try {
      final response = await api.post(
        ConstantApi.familyToggle,
      );
      final user = SendFamilyToggleProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, GetAllNotificationProviderModel>> getAllNotification() async {
    try {
      final response = await api.get(
        ConstantApi.notifications,
      );
      final user = GetAllNotificationProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, ReadAllNotificationProviderModel>> readAllNotification() async {
    try {
      final response = await api.post(
        ConstantApi.notificationsReadAll,
      );
      final user = ReadAllNotificationProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, ReadAllNotificationProviderModel>> readOneNotification({
    required String id,
  }) async {
    try {
      final response = await api.post(ConstantApi.readOneNotification(id));
      final user = ReadAllNotificationProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, GetAllChatsProviderModel>> getAllChat() async {
    try {
      final response = await api.get(ConstantApi.chat);
      final user = GetAllChatsProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, GetOneChatsProviderModel>> getOneChat({required int id}) async {
    try {
      final response = await api.get(ConstantApi.oneChat(id));
      final user = GetOneChatsProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, SendMessageProviderModel>> sendMessage(
      {required int userId, required TextEditingController message}) async {
    try {
      final response = await api.post(ConstantApi.sendMessage, data: {
        "message": message.text,
      }, queryParameters: {
        "user": userId,
      });
      final user = SendMessageProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }

  Future<Either<String, CommissionBankModel>> sendCommissionBank({
    required TextEditingController name,
    required TextEditingController email,
    required TextEditingController phone,
    required TextEditingController amountSold,
    required TextEditingController amountDue,
    required File? imageFile,
  }) async {
    try {
      final formData = FormData.fromMap({
        "name": name.text,
        "email": email.text,
        "phone": phone.text,
        "amount_sold": amountSold.text,
        "amount_due": amountDue.text,
        if (imageFile != null)
          "image": await MultipartFile.fromFile(
            imageFile.path,
            filename: imageFile.path.split('/').last,
          ),
      });

      final response = await api.post(
        ConstantApi.bankCommission,
        data: formData,
      );

      final user = CommissionBankModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, AmountProviderModel>> sendAmount({
    required TextEditingController amountSold,
  }) async {
    try {
      final formData = FormData.fromMap({
        "amount_sold": amountSold.text,
      });

      final response = await api.post(
        ConstantApi.amount,
        data: formData,
      );

      final user = AmountProviderModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    } catch (e) {
      return Left(e.toString());
    }
  }

  Future<Either<String, CommissionAllModel>> getAllCommission() async {
    try {
      final response = await api.get(ConstantApi.commissions);
      final user = CommissionAllModel.fromJson(response);
      return Right(user);
    } on ServerException catch (e) {
      return Left(e.errModel.message);
    }
  }
}
