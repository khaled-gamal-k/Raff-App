import 'endpoints.dart';

import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'api_error_handler.dart';

class DioFactory {
  DioFactory._();

  static Dio? _dioInstance;
  static final _storage = '';

  static Dio get dio => _dioInstance ??= _createDio();

  static Dio _createDio() {
    const timeOut = Duration(seconds: 30);
    final dio = Dio(
      BaseOptions(
        baseUrl: Endpoints.baseUrl,
        connectTimeout: timeOut,
        receiveTimeout: timeOut,
        followRedirects: true,
        maxRedirects: 5,
      ),
    );

    dio.interceptors.addAll([
      _createAuthInterceptor(),
      _createErrorInterceptor(),
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
      ),
    ]);

    return dio;
  }

  static InterceptorsWrapper _createAuthInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = _storage;
        options.headers['Authorization'] = 'Bearer $token';
        return handler.next(options);
      },
    );
  }

  static InterceptorsWrapper _createErrorInterceptor() {
    return InterceptorsWrapper(
      onError: (error, handler) async {
        final responseCode = error.response?.statusCode;

        if (responseCode == 401 || responseCode == 403) {}

        ServerFailure.fromDioException(error);
        return handler.next(error);
      },
    );
  }
}
