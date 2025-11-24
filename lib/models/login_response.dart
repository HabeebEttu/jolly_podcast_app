import 'package:jolly_podcast_app/models/user.dart';

class LoginResponse {
  final String? token;
  final User? user;
  final String? message;

  LoginResponse({this.token, this.user, this.message});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'] ?? json['data']['token'], // Extract from response
      user: json['data'] != null ? User.fromJson(json['data']) : null,
      message: json['message'],
    );
  }
}
