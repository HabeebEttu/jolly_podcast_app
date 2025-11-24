import 'package:dio/dio.dart';

class ApiService {
  late Dio dio;

  ApiService() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'http://13.49.46.240:9000/#/Consumer/get_api_podcast_podcastId_status',
        connectTimeout: Duration(seconds: 30),
        receiveTimeout: Duration(seconds: 30),
      ),
    );

    dio.interceptors.add(LogInterceptor());
  }

  void setToken(String token) {
    dio.options.headers['Authorization'] = 'Bearer $token';
  }

  Future<Map<String, dynamic>> login(String phone, String password) async {
    try {
      final response = await dio.post(
        '/api/auth/login',
        data: {'phone_number': phone, 'password': password},

      );
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getPodcasts({
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      final response = await dio.get(
        '/api/podcasts/top-jolly',
        queryParameters: {'page': page, 'per_page': perPage},
      );
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getEpisodes(int podcastId) async {
    try {
      final response = await dio.get('/api/podcasts/$podcastId/episodes');
      return response.data;
    } catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(dynamic error) {
    if (error is DioException) {
      if (error.response?.statusCode == 401) {
        return 'Unauthorized: Invalid credentials';
      } else if (error.response?.statusCode == 404) {
        return 'Not found';
      } else if (error.type == DioExceptionType.connectionTimeout) {
        return 'Connection timeout';
      }
      return error.response?.data['message'] ?? 'An error occurred';
    }
    return 'An unexpected error occurred';
  }
}
