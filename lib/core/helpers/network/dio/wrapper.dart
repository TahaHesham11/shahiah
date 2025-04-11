import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../../core/consts/strings.dart';
import '../../di/di.dart';
import '../../local/cache_helper.dart';
import '../../local/enum_init.dart';
import '../../translation/main_app_bloc.dart';
import 'dio_helper.dart';
import 'interceptors/app_interceptor.dart';

typedef RequestCallback = Future<Map<String, dynamic>> Function();
typedef ResponseCallback = Future<void> Function(Response);
typedef ErrorCallback = Future<void> Function(DioException);

class DioImpl extends DioHelper {
  final RequestCallback? onRequest;
  final ResponseCallback? onResponse;
  final ErrorCallback? onError;

  late Dio _client;

  DioImpl({this.onResponse, this.onRequest, this.onError}) {
    String lang = mainAppBloc.lang.value;
    final userType = di<CacheHelper>().get(CachingKey.userData);
    _client = Dio()
      ..interceptors.addAll(
        [
          PrettyDioLogger(
            requestHeader: true,
            requestBody: true,
            responseBody: true,
            responseHeader: false,
            error: true,
            compact: true,
            maxWidth: 90,
            enabled: kDebugMode,
            filter: (options, args) {
              if (options.path.contains('/posts')) return false;
              return !args.isResponse || !args.hasUint8ListData;
            },
          ),
          AppInterceptors(onRequest, onResponse, onError),
        ],
      )
      ..options.baseUrl = AppStrings.baseUrl + userType
      ..options.headers.addAll({
        'Accept': 'application/json',
        'Accept-Language': lang,
      });
  }

  @override
  Future<Response<T>> get<T>(String url, {Map<String, dynamic>? queryParams}) {
    return _client.get(url, queryParameters: queryParams);
  }

  @override
  Future<Response<T>> post<T>(String url, {dynamic data, Map<String, dynamic>? queryParams}) {
    return _client.post(url, data: data, queryParameters: queryParams);
  }

  @override
  Future<Response<T>> put<T>(String url, {dynamic data, Map<String, dynamic>? queryParams}) {
    return _client.put(url, data: data, queryParameters: queryParams);
  }

  @override
  Future<Response<T>> delete<T>(String url, {dynamic data, Map<String, dynamic>? queryParams}) {
    return _client.delete(url, data: data, queryParameters: queryParams);
  }
}
