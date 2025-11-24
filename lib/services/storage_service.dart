import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  late SharedPreferences _preferences;
  static const String _tokenKey = 'auth_token';

  Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
  }

  Future<void> saveToken(String token) async {
    await _preferences.setString(_tokenKey, token);
  }

  Future<String?> getToken() async {
    return _preferences.getString(_tokenKey);
  }

  Future<void> removeToken() async {
    await _preferences.remove(_tokenKey);
  }
  bool hasToken() {
    return _preferences.containsKey(_tokenKey);
  }
   Future<void> saveUser(String userJson) async {
    await _preferences.setString('user_data', userJson);
  }

  String? getUser() {
    return _preferences.getString('user_data');
  }
}
