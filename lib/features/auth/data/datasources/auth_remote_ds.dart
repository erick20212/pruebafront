import 'package:dio/dio.dart';
import '../models/auth_response.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponse> login({
    required String usernameOrEmail,
    required String password,
  });

  Future<AuthResponse> register({
    required String username,
    required String email,
    required String password,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio client;
  AuthRemoteDataSourceImpl(this.client);

  @override
  Future<AuthResponse> login({
    required String usernameOrEmail,
    required String password,
  }) async {
    final res = await client.post('/auth/login', data: {
      'usernameOrEmail': usernameOrEmail,
      'password': password,
    });
    return AuthResponse.fromJson(res.data as Map<String, dynamic>);
  }

  @override
  Future<AuthResponse> register({
    required String username,
    required String email,
    required String password,
  }) async {
    final res = await client.post('/auth/register', data: {
      'username': username,
      'email': email,
      'password': password,
    });
    return AuthResponse.fromJson(res.data as Map<String, dynamic>);
  }
}
