import 'package:flutter/material.dart';
import 'package:jolly_podcast_app/models/user.dart';
import 'package:jolly_podcast_app/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService authService;
  AuthProvider({required this.authService});
  String? _token;
  User? _user;
  bool _isLoading = false;
  String? _error;
  get token => _token;
  get user => _user;
  get isLoading => _isLoading;
  get error => _error;
  void clearError() {
    _error = null;
    notifyListeners();
  }
  Future<bool> login(String phoneNumber, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final res = await authService.login(phoneNumber, password);
      _token = res.token;
      _user = res.user;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _token = null;
    _user = null;
    await authService.logout();
    notifyListeners();
  }
}
