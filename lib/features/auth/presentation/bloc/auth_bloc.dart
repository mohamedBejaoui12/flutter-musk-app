import 'package:musk_app/core/state/simple_bloc.dart';
import '../../domain/usecases/auth_utils_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends SimpleBloc<AuthState, AuthEvent> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogoutUseCase logoutUseCase;
  final CheckAuthUseCase checkAuthUseCase;

  AuthBloc({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
    required this.checkAuthUseCase,
  }) : super(AuthInitial());

  @override
  Future<void> add(AuthEvent event) async {
    if (event is AppStarted) {
      await _onAppStarted(event);
      return;
    }
    if (event is LoginRequested) {
      await _onLoginRequested(event);
      return;
    }
    if (event is RegisterRequested) {
      await _onRegisterRequested(event);
      return;
    }
    if (event is LogoutRequested) {
      await _onLogoutRequested(event);
    }
  }

  Future<void> _onAppStarted(AppStarted event) async {
    final result = await checkAuthUseCase();
    result.fold(
      (failure) => emit(AuthUnauthenticated()),
      (user) {
        if (user != null) {
          emit(AuthAuthenticated(user));
        } else {
          emit(AuthUnauthenticated());
        }
      },
    );
  }

  Future<void> _onLoginRequested(LoginRequested event) async {
    emit(AuthLoading());
    final result = await loginUseCase(event.email, event.password);
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> _onRegisterRequested(RegisterRequested event) async {
    emit(AuthLoading());
    final result = await registerUseCase(
      firstName: event.firstName,
      lastName: event.lastName,
      email: event.email,
      password: event.password,
    );
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  Future<void> _onLogoutRequested(LogoutRequested event) async {
    emit(AuthLoading());
    await logoutUseCase();
    emit(AuthUnauthenticated());
  }
}
