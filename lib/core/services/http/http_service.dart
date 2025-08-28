import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

abstract class HttpService {
  Future<Response> get(String endpoint, {Map<String, dynamic>? queryParameters});
  Future<Response> post(String endpoint, {dynamic data});
  Future<Response> put(String endpoint, {dynamic data});
  Future<Response> delete(String endpoint);
}

class HttpServiceImpl implements HttpService {
  final Dio _dio;

  HttpServiceImpl(this._dio) {
    _setupInterceptors();
  }

  void _setupInterceptors() {
    _dio.options.baseUrl = 'https://api.themoviedb.org/3';
    _dio.options.connectTimeout = const Duration(milliseconds: 30000);
    _dio.options.receiveTimeout = const Duration(milliseconds: 30000);

    // Add logging interceptor for debugging
    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (object) {
          // Only log in debug mode
          if (const bool.fromEnvironment('dart.vm.product') == false) {
            // Using debugPrint instead of print for better performance
            debugPrint(object.toString());
          }
        },
      ),
    );

    // Add API key interceptor
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // API key will be added here when configured
          // options.queryParameters['api_key'] = apiKey;
          handler.next(options);
        },
        onError: (error, handler) {
          // Handle common HTTP errors here
          _handleError(error);
          handler.next(error);
        },
      ),
    );
  }

  void _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw Exception('Connection timeout');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        switch (statusCode) {
          case 401:
            throw Exception('Unauthorized - Check API key');
          case 404:
            throw Exception('Resource not found');
          case 500:
            throw Exception('Server error');
          default:
            throw Exception('HTTP Error: $statusCode');
        }
      case DioExceptionType.cancel:
        throw Exception('Request cancelled');
      case DioExceptionType.unknown:
      default:
        throw Exception('Network error occurred');
    }
  }

  @override
  Future<Response> get(String endpoint, {Map<String, dynamic>? queryParameters}) {
    return _dio.get(endpoint, queryParameters: queryParameters);
  }

  @override
  Future<Response> post(String endpoint, {dynamic data}) {
    return _dio.post(endpoint, data: data);
  }

  @override
  Future<Response> put(String endpoint, {dynamic data}) {
    return _dio.put(endpoint, data: data);
  }

  @override
  Future<Response> delete(String endpoint) {
    return _dio.delete(endpoint);
  }
}
