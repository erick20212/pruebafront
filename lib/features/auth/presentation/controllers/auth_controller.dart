// lib/features/auth/presentation/controllers/auth_controller.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/login.dart';
import '../../domain/usecases/register_user.dart';
import '../providers/auth_providers.dart';

class AuthState {
  final User? user;
  final bool loading;
  final String? error;

  const AuthState({this.user, this.loading = false, this.error});

  AuthState copyWith({User? user, bool? loading, String? error}) {
    return AuthState(
      user: user ?? this.user,
      loading: loading ?? this.loading,
      error: error,
    );
  }
}

class AuthController extends StateNotifier<AuthState> {
  final Ref ref;
  AuthController(this.ref) : super(const AuthState());

  Future<void> login({
    required String usernameOrEmail,
    required String password,
  }) async {
    state = state.copyWith(loading: true, error: null);
    try {
      final usecase = Login(ref.read(authRepositoryProvider));
      final (user, _) = await usecase((usernameOrEmail, password)); // <- sin _token
      state = AuthState(user: user, loading: false);
      ref.invalidate(tokenProvider); // <- reemplaza refresh por invalidate
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    state = state.copyWith(loading: true, error: null);
    try {
      final usecase = RegisterUser(ref.read(authRepositoryProvider));
      final (user, _) = await usecase((username, email, password)); // <- sin _token
      state = AuthState(user: user, loading: false);
      ref.invalidate(tokenProvider); // <- invalidate
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).logout();
    state = const AuthState();
    ref.invalidate(tokenProvider); // <- invalidate
  }
}

final authControllerProvider =
    StateNotifierProvider<AuthController, AuthState>(
  (ref) => AuthController(ref),
);
