import 'dart:io';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import 'package:kebar_restaurant/core/handlers/http_service.dart';
import 'package:kebar_restaurant/features/auth/domain/entities/registration/registration.dart';
import 'package:kebar_restaurant/features/auth/domain/entities/registration/registration_response.dart';
import 'package:kebar_restaurant/features/auth/domain/verification/entities/verification_code_response.dart';
import 'package:kebar_restaurant/features/auth/domain/verification/entities/verification_confirm_response.dart';
import 'package:kebar_restaurant/features/auth/domain/entities/login/login_response.dart';

abstract class AuthRemoteDataSource {
  Future<RegistrationResponse> register(RegistrationRequest registration);
  Future<VerificationCodeResponse> sendVerificationCode(String phoneNumber);
  Future<VerificationConfirmResponse> verifyOtp(String phoneNumber, String otp);
  Future<LoginResponse> login(String email, String password);
}

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {

  @override
  Future<RegistrationResponse> register(RegistrationRequest registration) async {
    try {
      // Create a FormData object for multipart request
      final FormData formData = FormData.fromMap({
        'first_name': registration.firstName.value.getOrElse(() => ''),
        'last_name': registration.lastName.value.getOrElse(() => ''),
        'email': registration.email.value.getOrElse(() => ''),
        'password': registration.password.value.getOrElse(() => ''),
        'phone': registration.phone.value.getOrElse(() => ''),
        'user_type': registration.userType?.value.getOrElse(() => 'USER') ?? 'USER',
        // Add FCM token if needed - assuming a default value for now
        'fcmtoken': 'default_fcm_token', 
      });
      
      // Use the HttpService with multipart flag set to true
      final response = await getIt<HttpService>()
          .client(isMultipart: true)
          .post('/users/register', data: formData);
      
      return RegistrationResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      rethrow;
    }
  }

  @override
  Future<VerificationCodeResponse> sendVerificationCode(String phoneNumber) async {
    try {
      final data = <String, dynamic>{
        'phone_number': phoneNumber,
      };
      
      final response = await getIt<HttpService>().client().post(
        '/verify/send',
        data: data,
      );
      
      return VerificationCodeResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      rethrow;
    }
  }

  @override
  Future<VerificationConfirmResponse> verifyOtp(String phoneNumber, String otp) async {
    try {
      final data = <String, dynamic>{
        'phone_number': phoneNumber,
        'otp': otp,
      };
      
      final response = await getIt<HttpService>().client().post(
        '/verify/confirm',
        data: data,
      );
      
      return VerificationConfirmResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      rethrow;
    }
  }

  @override
  Future<LoginResponse> login(String email, String password) async {
    try {
      final data = <String, dynamic>{
        'email': email,
        'password': password,
      };
      
      final response = await getIt<HttpService>().client().post(
        '/users/login',
        data: data,
      );
      
      return LoginResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      rethrow;
    }
  }
}
