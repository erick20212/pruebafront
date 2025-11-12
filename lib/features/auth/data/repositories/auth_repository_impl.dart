import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_ds.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  final FlutterSecureStorage storage;
  static const _kToken = 'ACCESS_TOKEN';

  AuthRepositoryImpl(this.remote, this.storage);

  @override
  Future<(User, String)> login({
    required String usernameOrEmail,
    required String password,
  }) async {
    final r = await remote.login(
      usernameOrEmail: usernameOrEmail,
      password: password,
    );
    await storage.write(key: _kToken, value: r.accessToken);
    return (r.user.toEntity(), r.accessToken);
  }

  @override
  Future<(User, String)> register({
    required String username,
    required String email,
    required String password,
  }) async {
    final r = await remote.register(
      username: username,
      email: email,
      password: password,
    );
    await storage.write(key: _kToken, value: r.accessToken);
    return (r.user.toEntity(), r.accessToken);
  }

  @override
  Future<void> logout() async => storage.delete(key: _kToken);

  @override
  Future<String?> currentToken() => storage.read(key: _kToken);
}
