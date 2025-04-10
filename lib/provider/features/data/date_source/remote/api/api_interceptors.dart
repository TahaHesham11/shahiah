import 'package:dio/dio.dart';

import '../../local/cache_helper.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    String? token = await CacheHelper.getData(key: 'token');
    // options.headers['Accept-Language'] = GlobalRouter.currentContext!.locale.languageCode == 'en' ? 'en' : 'ar';
    options.headers['Authorization'] = token != null ? 'Bearer $token' : null;
    super.onRequest(options, handler);
  }
}
