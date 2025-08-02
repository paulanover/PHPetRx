import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import '../../models/user.dart';
import '../../constants/api_constants.dart';

part 'auth_service.g.dart';

@RestApi()
abstract class AuthService {
  factory AuthService(Dio dio) = _AuthService;

  @POST(ApiConstants.login)
  Future<LoginResponse> login(@Body() LoginRequest request);

  @POST(ApiConstants.register)
  Future<LoginResponse> register(@Body() RegisterRequest request);

  @POST(ApiConstants.refreshToken)
  Future<LoginResponse> refreshToken(@Body() Map<String, String> refreshToken);

  @POST(ApiConstants.logout)
  Future<void> logout();

  @POST(ApiConstants.verifyMfa)
  Future<LoginResponse> verifyMfa(@Body() Map<String, String> mfaCode);

  @POST(ApiConstants.resetPassword)
  Future<void> resetPassword(@Body() Map<String, String> email);
}

class AuthRepository {
  final AuthService _authService;

  AuthRepository(this._authService);

  Future<LoginResponse> login(String email, String password) async {
    try {
      final request = LoginRequest(email: email, password: password);
      return await _authService.login(request);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<LoginResponse> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String? phoneNumber,
  }) async {
    try {
      final request = RegisterRequest(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        phoneNumber: phoneNumber,
      );
      return await _authService.register(request);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<LoginResponse> refreshToken(String refreshToken) async {
    try {
      return await _authService.refreshToken({'refreshToken': refreshToken});
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> logout() async {
    try {
      await _authService.logout();
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<LoginResponse> verifyMfa(String code) async {
    try {
      return await _authService.verifyMfa({'code': code});
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      await _authService.resetPassword({'email': email});
    } catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(dynamic error) {
    if (error is DioException) {
      if (error.response?.data != null && error.response?.data is Map) {
        final errorData = error.response?.data as Map<String, dynamic>;
        return errorData['message'] ?? 'An error occurred';
      }
      return error.message ?? 'Network error occurred';
    }
    return error.toString();
  }
}
