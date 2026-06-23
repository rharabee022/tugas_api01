import 'package:dio/dio.dart';

class DioClient {
  static Dio getDio() {
    final dio = Dio();


    dio.interceptors.add(
      LogInterceptor(request: true, requestBody: true, responseBody: true),
    );

    return dio;
  }
}
