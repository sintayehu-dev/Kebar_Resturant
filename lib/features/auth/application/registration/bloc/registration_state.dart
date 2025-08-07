import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kebar_restaurant/core/value_object/value_objects.dart';
import 'package:kebar_restaurant/features/auth/domain/entities/registration/registration_response.dart';
import 'package:kebar_restaurant/features/auth/domain/verification/entities/verification_code_response.dart';

part 'registration_state.freezed.dart';

@freezed
class RegistrationState with _$RegistrationState {
  const factory RegistrationState({
    required Name firstName,
    required Name lastName,
    required EmailAddress email,
    required Password password,
    required ConfirmPassword confirmPassword,
    required PhoneNumber phone,

    required TermsAcceptance termsAcceptance,
    @Default(false) bool isLoading,
    @Default(false) bool isRegistrationError,
    @Default(false) bool showErrorMessages,
    @Default(false) bool showPassword,
    @Default(false) bool showConfirmPassword,
    @Default('') String errorMessage,
    @Default(false) bool verificationSent,
    RegistrationResponse? registrationResponse,
    VerificationCodeResponse? verificationResponse,
  }) = _RegistrationState;

  const RegistrationState._();

  bool get isPasswordValid => password.isValid();
  bool get isFormValid =>
      firstName.isValid() &&
      lastName.isValid() &&
      email.isValid() &&
      password.isValid() &&
      confirmPassword.isValid() &&
      phone.isValid() &&
      termsAcceptance.isValid();
}
