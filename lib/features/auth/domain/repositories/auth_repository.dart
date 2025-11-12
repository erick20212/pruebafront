import '../entities/user.dart';

abstract class AuthRepository {
  Future<(User user, String accessToken)> login({
    required String usernameOrEmail,
    required String password,
  });

  Future<(User user, String accessToken)> register({
    required String username,
    required String email,
    required String password,
  });

  Future<void> logout();
  Future<String?> currentToken();
}
