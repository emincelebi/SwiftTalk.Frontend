import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:swifttalk_frontend/features/auth/domain/usecases/login_use_case.dart';
import 'package:swifttalk_frontend/features/auth/domain/usecases/register_use_case.dart';
import 'package:swifttalk_frontend/features/auth/presentation/bloc/auth_event.dart';
import 'package:swifttalk_frontend/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final RegisterUseCase registerUseCase;
  final LoginUseCase loginUseCase;
  final _storage = const FlutterSecureStorage();

  AuthBloc({required this.registerUseCase, required this.loginUseCase})
    : super(AuthInitial()) {
    on<LoginEvent>(_onLogin);
    on<RegisterEvent>(_onRegister);
  }

  Future<void> _onRegister(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await registerUseCase(
        event.username,
        event.email,
        event.password,
      );
      emit(
        AuthSuccess(message: 'Registration successful for ${user.username}'),
      );
    } catch (e) {
      emit(AuthFailure(error: 'Registration failed: ${e.toString()}'));
    }
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await loginUseCase(event.email, event.password);
      await _storage.write(key: 'token', value: user.token);
      await _storage.write(key: 'userId', value: user.id);
      emit(AuthSuccess(message: 'Login successful for ${user.username}'));
    } catch (e) {
      emit(AuthFailure(error: 'Login failed: ${e.toString()}'));
    }
  }
}
