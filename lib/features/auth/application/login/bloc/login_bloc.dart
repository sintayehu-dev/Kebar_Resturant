import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/handlers/app_connectivity.dart';
import 'package:kebar_restaurant/core/handlers/network_exceptions.dart';
import 'package:kebar_restaurant/core/value_object/value_objects.dart';
import 'package:kebar_restaurant/features/auth/application/login/bloc/login_event.dart';
import 'package:kebar_restaurant/features/auth/application/login/bloc/login_state.dart';
import 'package:kebar_restaurant/features/auth/domain/entities/login/login_request.dart';
import 'package:kebar_restaurant/features/auth/domain/repositories/auth_repository.dart';

@injectable
class LoginBloc extends Bloc<LoginEvent, LoginState> {

  LoginBloc(this._authRepository) : super(
    LoginState(
      email: EmailAddress(''),
      password: Password(''),
    ),
  ) {
    on<EmailChanged>(_onEmailChanged);
    on<PasswordChanged>(_onPasswordChanged);
    on<ToggleShowPassword>(_onToggleShowPassword);
    on<LoginSubmitted>(_onLoginSubmitted);
  }
  final AuthRepository _authRepository;

  void _onEmailChanged(EmailChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(
      email: EmailAddress(event.email.trim()),
    ),);
  }

  void _onPasswordChanged(PasswordChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(
      password: Password(event.password.trim()),
    ),);
  }

  void _onToggleShowPassword(ToggleShowPassword event, Emitter<LoginState> emit) {
    emit(state.copyWith(showPassword: !state.showPassword));
  }

  Future<void> _onLoginSubmitted(LoginSubmitted event, Emitter<LoginState> emit) async {
    final connected = await AppConnectivity.connectivity();
    
    if (connected) {
      if (!state.email.isValid()) {
        emit(state.copyWith(showErrorMessages: true));
        return;
      }
      
      if (!state.password.isValid()) {
        emit(state.copyWith(showErrorMessages: true));
        return;
      }
      
      emit(state.copyWith(isLoading: true));
      
      // Extract email from email for API compatibility
      final email = state.email.value.getOrElse(() => '');
      final password = state.password.value.getOrElse(() => '');
      
      final result = await _authRepository.login(LoginRequest(email: email, password: password));
      
      await result.fold(
        (failure) async {
          // Extract just the error message
          final errorMessage = NetworkExceptions.getRawErrorMessage(failure);
          
          // For debugging
          print('Error message: $errorMessage');
          
          emit(state.copyWith(
            isLoading: false,
            isLoginError: true,
            errorMessage: errorMessage,
          ));
        },
        (success) async {
          // Tokens and user data are already stored in the repository
          if (!emit.isDone) {
            emit(state.copyWith(
              isLoading: false,
              isLoginError: false,
            ));
          }
        },
      );
    } else {
      emit(state.copyWith(
        isLoading: false,
        isLoginError: true,
        errorMessage: "No internet connection. Please check your network.",
      ));
    }
  }
}
