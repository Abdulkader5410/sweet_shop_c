import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String? token = sp.getString("token");

    options.headers["Authorization"] = token != null ? "Bearer $token" : null;

    options.headers['Accept-language'] = "en";
    super.onRequest(options, handler);
  }
}
