import 'package:dio/dio.dart';

import '../../../../../core/helpers/translation/all_translation.dart';
import 'error_model.dart';

class ServerException implements Exception {
  final ErrorModel errModel;

  ServerException({required this.errModel});
}

void handleDioExceptions(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
      throw ServerException(errModel: ErrorModel.fromJson(e.response!.data));
    case DioExceptionType.sendTimeout:
      throw ServerException(errModel: ErrorModel.fromJson(e.response!.data));
    case DioExceptionType.receiveTimeout:
      throw ServerException(errModel: ErrorModel.fromJson(e.response!.data));
    case DioExceptionType.badCertificate:
      throw ServerException(errModel: ErrorModel.fromJson(e.response!.data));
    case DioExceptionType.cancel:
      throw ServerException(errModel: ErrorModel.fromJson(e.response!.data));
    case DioExceptionType.connectionError:
      throw ServerException(errModel: ErrorModel(message: 'No internet connection'.tr));
    case DioExceptionType.unknown:
      throw ServerException(errModel: ErrorModel(message: 'Something went wrong, please try again'.tr));
    case DioExceptionType.badResponse:
      switch (e.response?.statusCode) {
        case 400: // Bad request
          throw ServerException(errModel: ErrorModel.fromJson(e.response!.data));
        case 401: //unauthorized
          // CacheHelper.removeData(key: 'token');
          // AuthToken.token = null;
          // GlobalRouter.navigateAndPopAll(const UserLoginView());
          throw ServerException(errModel: ErrorModel.fromJson(e.response!.data));
        case 403: //forbidden
          throw ServerException(errModel: ErrorModel.fromJson(e.response!.data));
        case 404: //not found
          throw ServerException(errModel: ErrorModel.fromJson(e.response!.data));
        case 409: //coefficient
          throw ServerException(errModel: ErrorModel.fromJson(e.response!.data));
        case 422: //  Unprocessable Entity
          throw ServerException(errModel: ErrorModel.fromJson(e.response!.data));
        case 500: // Internal Server Error
          throw ServerException(errModel: ErrorModel.fromJson(e.response!.data));
        case 504: // Server exception
          throw ServerException(errModel: ErrorModel.fromJson(e.response!.data));
        default:
          throw ServerException(errModel: ErrorModel(message: 'Something went wrong, please try again'.tr));
      }
  }
}
