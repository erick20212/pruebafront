import '../../../../core/usecase/usecase.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class Login implements UseCase<(User, String), (String usernameOrEmail, String password)> {
  final AuthRepository repo;
  Login(this.repo);

  @override
  Future<(User, String)> call((String, String) params) {
    final (usernameOrEmail, password) = params;
    return repo.login(usernameOrEmail: usernameOrEmail, password: password);
  }
}
