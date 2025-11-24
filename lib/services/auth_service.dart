
import 'package:jolly_podcast_app/models/login_response.dart';
import 'package:jolly_podcast_app/services/api_service.dart';
import 'package:jolly_podcast_app/services/storage_service.dart';

class AuthService {
  final ApiService apiService;
  final StorageService storageService;
  
  AuthService({
    required this.apiService,
    required this.storageService,
  });
  
  Future<LoginResponse> login(String phone, String password) async {
    if (phone.isEmpty || password.isEmpty) {
      throw Exception('Phone and password cannot be empty');
    }
    
    try {
      final response = await apiService.login(phone, password);
      
      final loginResponse = LoginResponse.fromJson(response);
      
      if (loginResponse.token != null) {
        await storageService.saveToken(loginResponse.token!);
        apiService.setToken(loginResponse.token!);
      }
      
      return loginResponse;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }
  
  Future<String?> getStoredToken() async {
    final token = await storageService.getToken();
    if (token != null) {
      apiService.setToken(token);
    }
    return token;
  }
  
  Future<void> logout() async {
    await storageService.removeToken();
    apiService.dio.options.headers.remove('Authorization');
  }
}