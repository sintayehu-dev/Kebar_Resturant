import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/features/auth/domain/entities/registration/registration.dart';
import 'package:kebar_restaurant/features/auth/domain/entities/registration/registration_response.dart';
import 'package:kebar_restaurant/features/auth/domain/verification/entities/verification_code_response.dart';
import 'package:kebar_restaurant/features/auth/domain/verification/entities/verification_confirm_response.dart';
import 'package:kebar_restaurant/features/auth/domain/entities/login/login_response.dart';
import 'package:kebar_restaurant/features/auth/domain/entities/login/login_request.dart';

abstract class AuthRemoteDataSource {
  Future<RegistrationResponse> register(RegistrationRequest registration);
  Future<VerificationCodeResponse> sendVerificationCode(String phoneNumber);
  Future<VerificationConfirmResponse> verifyOtp(String phoneNumber, String otp);
  Future<LoginResponse> login(String email, String password);
}

@Injectable(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio = Dio();
  static const String _baseUrl = 'https://resturantorderapp.onrender.com';

  @override
  Future<RegistrationResponse> register(
      RegistrationRequest registration) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/users/signup',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
        data: registration.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return RegistrationResponse.fromJson(response.data);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          error: 'Registration failed with status: ${response.statusCode}',
          type: DioExceptionType.badResponse,
        );
      }
    } on DioException catch (e) {
      // Re-throw DioException as is
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: '/users/signup'),
        error: 'Registration failed: $e',
        type: DioExceptionType.unknown,
      );
    }
  }

  @override
  Future<VerificationCodeResponse> sendVerificationCode(
      String phoneNumber) async {
    try {
      // Mock successful verification code response
      await Future.delayed(
          const Duration(seconds: 1)); // Simulate network delay

      return VerificationCodeResponse.fromJson({
        'success': true,
        'message': 'Verification code sent successfully',
        'expires_at':
            DateTime.now().add(const Duration(minutes: 5)).toIso8601String(),
      });
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: '/verify/send'),
        error: 'Failed to send verification code: $e',
        type: DioExceptionType.unknown,
      );
    }
  }

  @override
  Future<VerificationConfirmResponse> verifyOtp(
      String phoneNumber, String otp) async {
    try {
      // Mock successful OTP verification response
      await Future.delayed(
          const Duration(seconds: 1)); // Simulate network delay

      return VerificationConfirmResponse.fromJson({
        'success': true,
        'message': 'OTP verified successfully',
        'verified': true,
      });
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: '/verify/confirm'),
        error: 'OTP verification failed: $e',
        type: DioExceptionType.unknown,
      );
    }
  }

  @override
  Future<LoginResponse> login(String email, String password) async {
    try {
      final loginRequest = LoginRequest(email: email, password: password);
      
      final response = await _dio.post(
        '$_baseUrl/users/login',
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
        data: loginRequest.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return LoginResponse.fromJson(response.data);
      } else {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          error: 'Login failed with status: ${response.statusCode}',
          type: DioExceptionType.badResponse,
        );
      }
    } on DioException catch (e) {
      // Re-throw DioException as is
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: '/users/login'),
        error: 'Login failed: $e',
        type: DioExceptionType.unknown,
      );
    }
  }
}
