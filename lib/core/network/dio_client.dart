import 'package:dio/dio.dart';

class DioFactory {
  static Dio create({required String baseUrl, String? token}) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );

    if (token != null && token.isNotEmpty) {
      dio.interceptors.add(
        InterceptorsWrapper(onRequest: (options, handler) {
          options.headers['Authorization'] = 'Bearer $token';
          handler.next(options);
        }),
      );
    }

    return dio;
  }
}
