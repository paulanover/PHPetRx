import '../../models/user.dart';

class MockAuthService {
  static Future<LoginResponse> mockLogin(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock validation
    if (email == 'demo@petpal.com' && password == 'demo123') {
      final user = User(
        id: 'mock-user-id',
        email: email,
        firstName: 'Demo',
        lastName: 'User',
        phoneNumber: '+1234567890',
        address: '123 Pet Street, Animal City',
        profilePicture: null,
        isEmailVerified: true,
        isMfaEnabled: false,
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now(),
      );
      
      return LoginResponse(
        accessToken: 'mock-access-token-${DateTime.now().millisecondsSinceEpoch}',
        refreshToken: 'mock-refresh-token-${DateTime.now().millisecondsSinceEpoch}',
        user: user,
        requiresMfa: false,
      );
    } else {
      throw 'Invalid email or password';
    }
  }
  
  static Future<LoginResponse> mockRegister({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    String? phoneNumber,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    
    final user = User(
      id: 'mock-user-id-${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneNumber,
      address: null,
      profilePicture: null,
      isEmailVerified: false,
      isMfaEnabled: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    
    return LoginResponse(
      accessToken: 'mock-access-token-${DateTime.now().millisecondsSinceEpoch}',
      refreshToken: 'mock-refresh-token-${DateTime.now().millisecondsSinceEpoch}',
      user: user,
      requiresMfa: false,
    );
  }
}
