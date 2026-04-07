import '../../Domain/entities/auth_tokens.dart';

abstract class AuthRepository {
  Future<AuthTokens> login(String phoneNumber, String password);
}