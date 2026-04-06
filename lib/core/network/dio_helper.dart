import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:icon_assessment/core/constant/api_endpoints.dart';
import 'package:icon_assessment/core/network/cache_helper.dart';

class DioHelper {
  static late Dio dio;

  static void init() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        receiveDataWhenStatusError: true,
      ),
    );

    debugPrint('Dio initialized with base URL: ${dio.options.baseUrl}');

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = CacheHelper.getData(key: 'token');
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          options.headers.putIfAbsent('User-Agent', () => 'PostmanRuntime/7.32.3');
          if (['POST', 'PUT', 'PATCH'].contains(options.method) &&
              options.data != null &&
              options.data != '') {
            options.headers.putIfAbsent('Content-Type', () => 'application/json');
          }
          options.headers.putIfAbsent('Accept', () => 'application/json');
          return handler.next(options);
        },
      ),
    );
  }

  // Post request
  static Future<Response> postData({
    required String url,
    dynamic data,
    Options? options,
  }) async {
    return await dio.post(url, data: data, options: options);
  }

  // Get request
  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await dio.get(url, queryParameters: queryParameters, options: options);
  }

  // Put request
  static Future<Response> putData({
    required String url,
    dynamic data,
    Options? options,
  }) async {
    return await dio.put(url, data: data, options: options);
  }

  // Delete request
  static Future<Response> deleteData({
    required String url,
    Options? options,
  }) async {
    return await dio.delete(url, options: options);
  }
}
