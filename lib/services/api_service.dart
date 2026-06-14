import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/constants/api_constants.dart';

class ApiService {
  static final ApiService _instance =
  ApiService._internal();

  factory ApiService() => _instance;

  late Dio _dio;

  ApiService._internal() {
    _initializeDio();
  }

  void _initializeDio() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: Duration(
          milliseconds:
          ApiConstants.connectTimeout,
        ),
        receiveTimeout: Duration(
          milliseconds:
          ApiConstants.receiveTimeout,
        ),
        headers: {
          ApiConstants.contentType:
          ApiConstants.applicationJson,
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (
            options,
            handler,
            ) async {
          final token =
          await getAccessToken();

          if (token != null &&
              token.isNotEmpty) {
            options.headers[
            ApiConstants.authorization] =
            '${ApiConstants.bearer} $token';
          }

          handler.next(options);
        },

        onError: (
            DioException error,
            handler,
            ) {
          _handleError(error);
          handler.next(error);
        },
      ),
    );
  }

  Dio get dio => _dio;

  // ==========================
  // GET
  // ==========================

  Future<Response> get(
      String endpoint, {
        Map<String, dynamic>? queryParameters,
      }) async {
    try {
      return await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ==========================
  // POST
  // ==========================

  Future<Response> post(
      String endpoint, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
      }) async {
    try {
      return await _dio.post(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ==========================
  // PUT
  // ==========================

  Future<Response> put(
      String endpoint, {
        dynamic data,
      }) async {
    try {
      return await _dio.put(
        endpoint,
        data: data,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ==========================
  // PATCH
  // ==========================

  Future<Response> patch(
      String endpoint, {
        dynamic data,
      }) async {
    try {
      return await _dio.patch(
        endpoint,
        data: data,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ==========================
  // DELETE
  // ==========================

  Future<Response> delete(
      String endpoint, {
        dynamic data,
      }) async {
    try {
      return await _dio.delete(
        endpoint,
        data: data,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ==========================
  // TOKEN STORAGE
  // ==========================

  Future<void> saveAccessToken(
      String token,
      ) async {
    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
      'access_token',
      token,
    );
  }

  Future<String?> getAccessToken() async {
    final prefs =
    await SharedPreferences.getInstance();

    return prefs.getString(
      'access_token',
    );
  }

  Future<void> clearToken() async {
    final prefs =
    await SharedPreferences.getInstance();

    await prefs.remove(
      'access_token',
    );
  }

  // ==========================
  // FILE UPLOAD
  // ==========================

  Future<Response> uploadFile({
    required String endpoint,
    required String filePath,
    String fieldName = 'file',
  }) async {
    try {
      final formData = FormData.fromMap({
        fieldName: await MultipartFile
            .fromFile(filePath),
      });

      return await _dio.post(
        endpoint,
        data: formData,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // ==========================
  // ERROR HANDLER
  // ==========================

  String _handleError(
      DioException error,
      ) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout';

      case DioExceptionType.sendTimeout:
        return 'Send timeout';

      case DioExceptionType.receiveTimeout:
        return 'Receive timeout';

      case DioExceptionType.badResponse:
        return error.response?.data?[
        'message'] ??
            'Server error';

      case DioExceptionType.cancel:
        return 'Request cancelled';

      case DioExceptionType.connectionError:
        return 'No internet connection';

      default:
        return 'Something went wrong';
    }
  }
}