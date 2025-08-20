import 'package:swifttalk_frontend/features/auth/domain/entitites/user_entity.dart';
import 'package:swifttalk_frontend/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository authRepository;

  RegisterUseCase({required this.authRepository});

  Future<UserEntity> call(String username, String email, String password) {
    return authRepository.register(username, email, password);
  }
}
