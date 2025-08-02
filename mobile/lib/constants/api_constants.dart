class ApiConstants {
  // Base URL - Update this to match your NestJS backend
  static const String baseUrl = 'http://localhost:3000';
  
  // API Endpoints
  static const String apiVersion = '/api/v1';
  
  // Auth endpoints
  static const String login = '$apiVersion/auth/login';
  static const String register = '$apiVersion/auth/register';
  static const String refreshToken = '$apiVersion/auth/refresh';
  static const String logout = '$apiVersion/auth/logout';
  static const String verifyMfa = '$apiVersion/auth/verify-mfa';
  static const String resetPassword = '$apiVersion/auth/reset-password';
  
  // User endpoints
  static const String users = '$apiVersion/users';
  static const String userProfile = '$apiVersion/users/profile';
  
  // Pet endpoints
  static const String pets = '$apiVersion/pets';
  
  // Vet endpoints
  static const String vets = '$apiVersion/vets';
  static const String vetSearch = '$apiVersion/vets/search';
  
  // Appointment endpoints
  static const String appointments = '$apiVersion/appointments';
  
  // Medical records endpoints
  static const String medicalRecords = '$apiVersion/medical-records';
  
  // Payment endpoints
  static const String payments = '$apiVersion/payments';
  
  // File upload endpoints
  static const String fileUpload = '$apiVersion/file-upload';
  
  // Request timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);
  
  // Storage keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userDataKey = 'user_data';
}

// Mock service flags
const bool kUseMockAppointments = true;
const bool kUseMockPayments = true;
const bool kUseMockMedicalRecords = true;
const bool kUseMockChat = true;
const bool kUseMockNotifications = true;
const bool kUseMockPetHealth = true;
