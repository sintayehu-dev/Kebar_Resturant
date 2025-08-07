import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:kebar_restaurant/core/value_object/value_objects.dart';

part 'registration.freezed.dart';

@freezed
class RegistrationRequest with _$RegistrationRequest {
  const factory RegistrationRequest({
    required Name firstName,
    required Name lastName,
    required EmailAddress email,
    required Password password,
    required ConfirmPassword confirmPassword,
    required PhoneNumber phone,
    UserType? userType,
    required TermsAcceptance termsAcceptance,
  }) = _Registration;

  const RegistrationRequest._();

  factory RegistrationRequest.empty() => RegistrationRequest(
        firstName: Name(''),
        lastName: Name(''),
        email: EmailAddress(''),
        password: Password(''),
        confirmPassword: ConfirmPassword('', ''),
        phone: PhoneNumber(''),
        userType: UserType('USER'),
        termsAcceptance: TermsAcceptance(false),
      );

  bool isValid() {
    return firstName.isValid() &&
        lastName.isValid() &&
        email.isValid() &&
        password.isValid() &&
        confirmPassword.isValid() &&
        phone.isValid() &&
        (userType?.isValid() ?? true) &&
        termsAcceptance.isValid();
  }

  // Convert to JSON for API request
  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName.value.getOrElse(() => ''),
      'last_name': lastName.value.getOrElse(() => ''),
      'email': email.value.getOrElse(() => ''),
      'password': password.value.getOrElse(() => ''),
      'phone': phone.value.getOrElse(() => ''),
      'user_type': userType?.value.getOrElse(() => 'USER') ?? 'USER',
    };
  }
}
