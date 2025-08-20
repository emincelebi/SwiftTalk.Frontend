import 'package:swifttalk_frontend/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:swifttalk_frontend/features/auth/domain/entitites/user_entity.dart';
import 'package:swifttalk_frontend/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authremoteDataSource;

  AuthRepositoryImpl({required this.authremoteDataSource});

  @override
  Future<UserEntity> login(String email, String password) async {
    return await authremoteDataSource.login(email: email, password: password);
  }

  @override
  Future<UserEntity> register(
    String username,
    String email,
    String password,
  ) async {
    return await authremoteDataSource.register(
      email: email,
      username: username,
      password: password,
    );
  }
}
