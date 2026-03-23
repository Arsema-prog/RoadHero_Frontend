import '../../domain/entities/auth_tokens.dart';

class AuthResponseModel extends AuthTokens {
  AuthResponseModel({
    required super.accessToken,
    required super.refreshToken,
  });

  // This matches your JSON: { "token": "...", "refresh": "..." }
  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      accessToken: json['token'],
      refreshToken: json['refresh'],
    );
  }
}