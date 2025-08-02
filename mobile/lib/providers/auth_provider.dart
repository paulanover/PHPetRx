import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user.dart';
import '../services/api/api_client.dart';
import '../services/auth/auth_service.dart';
import '../services/auth/mock_auth_service.dart';
import '../constants/api_constants.dart';

// Development flag - set to true to use mock authentication
const bool kUseMockAuth = true;

// Auth state
enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthState {
  final AuthStatus status;
  final User? user;
  final String? error;

  AuthState({
    required this.status,
    this.user,
    this.error,
  });

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    String? error,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      error: error ?? this.error,
    );
  }
}

// Auth provider
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepository;
  final ApiClient _apiClient;

  AuthNotifier(this._authRepository, this._apiClient)
      : super(AuthState(status: AuthStatus.initial)) {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    try {
      final token = await _apiClient.getAuthToken();
      if (token != null) {
        // Try to get user data from storage
        final prefs = await SharedPreferences.getInstance();
        final userJson = prefs.getString(ApiConstants.userDataKey);
        if (userJson != null) {
          final user = User.fromJson(json.decode(userJson));
          state = AuthState(status: AuthStatus.authenticated, user: user);
        } else {
          // Token exists but no user data, clear tokens
          await _apiClient.clearTokens();
          state = AuthState(status: AuthStatus.unauthenticated);
        }
      } else {
        state = AuthState(status: AuthStatus.unauthenticated);
      }
    } catch (e) {
      state = AuthState(status: AuthStatus.unauthenticated);
    }
  }

  Future<void> login(String email, String password) async {
    state = state.copyWith(status: AuthStatus.loading, error: null);

    try {
      final LoginResponse response;
      
      if (kUseMockAuth) {
        response = await MockAuthService.mockLogin(email, password);
      } else {
        response = await _authRepository.login(email, password);
      }
      
      if (response.requiresMfa) {
        // Handle MFA flow
        state = state.copyWith(
          status: AuthStatus.error,
          error: 'MFA verification required',
        );
        return;
      }

      // Store tokens and user data
      await _apiClient.setAuthToken(response.accessToken);
      await _apiClient.setRefreshToken(response.refreshToken);
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(ApiConstants.userDataKey, json.encode(response.user.toJson()));

      state = AuthState(
        status: AuthStatus.authenticated,
        user: response.user,
      );
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.error,
        error: e.toString(),
      );
    }
  }

  Future<void> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String? phoneNumber,
  }) async {
    state = state.copyWith(status: AuthStatus.loading, error: null);

    try {
      final LoginResponse response;
      
      if (kUseMockAuth) {
        response = await MockAuthService.mockRegister(
          email: email,
          password: password,
          firstName: firstName,
          lastName: lastName,
          phoneNumber: phoneNumber,
        );
      } else {
        response = await _authRepository.register(
          email: email,
          password: password,
          firstName: firstName,
          lastName: lastName,
          phoneNumber: phoneNumber,
        );
      }

      // Store tokens and user data
      await _apiClient.setAuthToken(response.accessToken);
      await _apiClient.setRefreshToken(response.refreshToken);
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(ApiConstants.userDataKey, json.encode(response.user.toJson()));

      state = AuthState(
        status: AuthStatus.authenticated,
        user: response.user,
      );
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.error,
        error: e.toString(),
      );
    }
  }

  Future<void> logout() async {
    try {
      await _authRepository.logout();
    } catch (e) {
      // Continue with logout even if API call fails
    }

    // Clear local storage
    await _apiClient.clearTokens();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(ApiConstants.userDataKey);

    state = AuthState(status: AuthStatus.unauthenticated);
  }

  Future<void> verifyMfa(String code) async {
    state = state.copyWith(status: AuthStatus.loading, error: null);

    try {
      final response = await _authRepository.verifyMfa(code);

      // Store tokens and user data
      await _apiClient.setAuthToken(response.accessToken);
      await _apiClient.setRefreshToken(response.refreshToken);
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(ApiConstants.userDataKey, json.encode(response.user.toJson()));

      state = AuthState(
        status: AuthStatus.authenticated,
        user: response.user,
      );
    } catch (e) {
      state = state.copyWith(
        status: AuthStatus.error,
        error: e.toString(),
      );
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Providers
final apiClientProvider = Provider<ApiClient>((ref) {
  final client = ApiClient();
  client.initialize();
  return client;
});

final authServiceProvider = Provider<AuthService>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return AuthService(apiClient.dio);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final authService = ref.watch(authServiceProvider);
  return AuthRepository(authService);
});

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  final apiClient = ref.watch(apiClientProvider);
  return AuthNotifier(authRepository, apiClient);
});

// Convenience providers
final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authProvider).user;
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).status == AuthStatus.authenticated;
});
