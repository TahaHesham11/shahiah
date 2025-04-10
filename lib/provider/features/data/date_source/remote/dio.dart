// import 'dart:io';
//
// import 'package:dio/dio.dart';
// import 'package:dio/io.dart';
// import 'package:shahiah/translation/all_translation.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:pretty_dio_logger/pretty_dio_logger.dart';
//
// import '../../../../core/constants_api.dart';
// import '../local/cache_helper.dart';
//
// class DioHelper {
//   static Dio dio = Dio(BaseOptions(
//     baseUrl: ConstantApi.baseUrl,
//     receiveDataWhenStatusError: true,
//   ));
//
//   static init() {
//     dio.httpClientAdapter = DefaultHttpClientAdapter()
//       ..onHttpClientCreate = (HttpClient client) {
//         client.badCertificateCallback =
//             (X509Certificate cert, String host, int port) => true;
//         return client;
//       };
//     dio.interceptors.add(
//       PrettyDioLogger(
//         requestHeader: true,
//         requestBody: true,
//         responseBody: true,
//         responseHeader: false,
//         error: true,
//         compact: false,
//         maxWidth: 90,
//       ),
//     );
//   }
//
//   static Future<Response> getData({
//     required String url,
//     Map<String, dynamic>? query,
//     String? token,
//   }) async {
//     dio.options.headers = {
//       'Content-Type': 'application/json',
//       'Accept-Language': CacheHelper.getData(key: 'lang'),
//       'Authorization': 'Bearer $token',
//     };
//
//     return await dio.get(
//       url,
//       queryParameters: query,
//     );
//   }
//
//   static Future<Response> postData({
//     required String url,
//     Map<String, dynamic>? data, // Changed to dynamic to support FormData or Map
//     Map<String, dynamic>? query,
//     String? token,
//   }) async {
//     dio.options.headers = {
//       'Accept': 'application/json',
//       'Accept-Encoding': 'gzip, deflate, br',
//       'device-token': CacheHelper.getData(key: 'device_token'),
//       'os-type': Platform.operatingSystem,
//       'Accept-Language': CacheHelper.getData(key: 'lang'),
//       'Authorization': 'Bearer $token',
//     };
//     try {
//       return await dio.post(
//         url,
//         // data: data,
//         data: FormData.fromMap(data ?? {}),
//
//         queryParameters: query,
//       );
//     } catch (e, p) {
//       log("=========================");
//       log(e.toString());
//       log(p.toString());
//       log("=========================");
//       rethrow;
//     }
//   }
//
//   static Future<Response> updateData({
//     required String url,
//     Map<String, dynamic>? data, // Changed to dynamic to support FormData or Map
//     Map<String, dynamic>? query,
//     String? token,
//   }) async {
//     dio.options.headers = {
//       'Content-Type': 'application/json',
//       'Accept-Language': CacheHelper.getData(key: 'lang'),
//       'Authorization': 'Bearer $token',
//     };
//
//     return await dio.put(url, data: data, queryParameters: query);
//   }
//
//   static Future<Response> deleteData({
//     required String url,
//     Map<String, dynamic>? data,
//     Map<String, dynamic>? query,
//     String? token,
//   }) async {
//     dio.options.headers = {
//       'Content-Type': 'application/json',
//       'Accept-Language': CacheHelper.getData(key: 'lang'),
//       'Authorization': 'Bearer $token',
//     };
//
//     return await dio.delete(
//       url,
//       data: data,
//       queryParameters: query,
//     );
//   }
//
//   /// Handle errors in a centralized manner
//   static Response handleError(dynamic error) {
//     String errorMessage = 'unexpected'.tr;
//     int statusCode = 500;
//
//     if (error is DioException) {
//       switch (error.type) {
//         case DioExceptionType.cancel:
//           errorMessage = 'cancel'.tr;
//           statusCode = 499; // Custom status code for cancellation
//           break;
//         case DioExceptionType.connectionTimeout:
//           errorMessage = 'connectionTimeout'.tr;
//           statusCode = 408;
//           break;
//         case DioExceptionType.unknown:
//           errorMessage = 'unknown'.tr;
//           statusCode = 520; // Unknown error
//           break;
//         case DioExceptionType.receiveTimeout:
//           errorMessage = 'receiveTimeout'.tr;
//           statusCode = 504;
//           break;
//         case DioExceptionType.badResponse:
//           errorMessage = 'badResponse'.tr;
//           statusCode = error.response?.statusCode ?? 500;
//           break;
//         case DioExceptionType.sendTimeout:
//           errorMessage = 'sendTimeout'.tr;
//           statusCode = 408;
//           break;
//         case DioExceptionType.badCertificate:
//           errorMessage = 'badCertificate'.tr;
//           statusCode = 495; // SSL Certificate Error
//           break;
//         case DioExceptionType.connectionError:
//           errorMessage = 'connectionError'.tr;
//           statusCode = 503; // Service Unavailable
//           break;
//       }
//     } else {
//       errorMessage = 'unexpected'.tr;
//     }
//
//     return Response(
//       requestOptions: RequestOptions(path: ''),
//       statusCode: statusCode,
//       statusMessage: errorMessage,
//     );
//   }
// }
