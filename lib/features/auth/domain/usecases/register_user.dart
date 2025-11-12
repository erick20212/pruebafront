import '../../../../core/usecase/usecase.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class RegisterUser implements UseCase<(User, String), (String username, String email, String password)> {
  final AuthRepository repo;
  RegisterUser(this.repo);

  @override
  Future<(User, String)> call((String, String, String) params) {
    final (username, email, password) = params;
    return repo.register(username: username, email: email, password: password);
  }
}
