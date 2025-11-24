class AuthResponse {
  final String? token;
  final String? message;
  final Map<String, dynamic>? data;

  AuthResponse({this.token, this.message, this.data});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      token: json['token'],
      message: json['message'],
      data: json['data'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'token': token, 'message': message, 'data': data};
  }
}
