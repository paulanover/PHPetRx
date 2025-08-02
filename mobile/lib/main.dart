import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'screens/home/home_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/pets/add_pet_screen.dart';
import 'screens/appointments/book_appointment_screen.dart';
import 'screens/payments/payment_screen.dart';
import 'screens/medical_records/medical_records_screen.dart';
import 'screens/chat/chat_screen.dart';
import 'screens/chat/conversation_screen.dart';
import 'screens/notifications/notifications_screen.dart';
import 'screens/pets/pet_profile_screen.dart';
import 'screens/settings/settings_screen.dart';
import 'constants/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/theme_provider.dart';

void main() {
  runApp(
    const ProviderScope(
      child: PetPalConnectApp(),
    ),
  );
}

class PetPalConnectApp extends ConsumerWidget {
  const PetPalConnectApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeModeProvider);
    
    return MaterialApp.router(
      title: 'PetPal Connect',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}

// Router provider that depends on auth state
final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);
  
  return GoRouter(
    initialLocation: authState.status == AuthStatus.authenticated ? '/home' : '/login',
    redirect: (context, state) {
      final isAuthenticated = authState.status == AuthStatus.authenticated;
      final isLoggingIn = state.matchedLocation == '/login';
      
      if (!isAuthenticated && !isLoggingIn) {
        return '/login';
      }
      if (isAuthenticated && isLoggingIn) {
        return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/add-pet',
        builder: (context, state) => const AddPetScreen(),
      ),
      GoRoute(
        path: '/book-appointment/:vetId',
        builder: (context, state) {
          final vetId = state.pathParameters['vetId']!;
          final petId = state.uri.queryParameters['petId'];
          return BookAppointmentScreen(
            vetId: vetId,
            preselectedPetId: petId,
          );
        },
      ),
      GoRoute(
        path: '/payment/:appointmentId',
        builder: (context, state) {
          final appointmentId = state.pathParameters['appointmentId']!;
          final amount = double.parse(state.uri.queryParameters['amount'] ?? '75.0');
          return PaymentScreen(
            appointmentId: appointmentId,
            amount: amount,
          );
        },
      ),
      GoRoute(
        path: '/medical-records',
        builder: (context, state) {
          final petId = state.uri.queryParameters['petId'];
          return MedicalRecordsScreen(petId: petId);
        },
      ),
      GoRoute(
        path: '/chat',
        builder: (context, state) => const ChatScreen(),
      ),
      GoRoute(
        path: '/chat/:conversationId',
        builder: (context, state) {
          final conversationId = state.pathParameters['conversationId']!;
          return ConversationScreen(conversationId: conversationId);
        },
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/pets/:petId',
        builder: (context, state) {
          final petId = state.pathParameters['petId']!;
          return PetProfileScreen(petId: petId);
        },
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});
