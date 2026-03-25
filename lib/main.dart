import 'package:flutter/material.dart';
import 'screens/intro_screen.dart';
import 'screens/login_manager_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/otp_verify_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/otp_reset_screen.dart';
import 'screens/home_screen.dart';
import 'services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Check if user is already logged in
  final bool loggedIn = await AuthService.isLoggedIn();
  
  runApp(MyApp(initialRoute: loggedIn ? '/home' : '/'));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  
  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Đặc Sản Việt',
      theme: ThemeData(
        primaryColor: const Color(0xFF1A1F3C),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A1F3C),
          secondary: const Color(0xFFD4A017),
        ),
        useMaterial3: true,
      ),
      initialRoute: initialRoute,
      routes: {
        '/': (context) => const IntroScreen(),
        '/login-manager': (context) => const LoginManagerScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/otp-verify': (context) => const OtpVerifyScreen(),
        '/forgot-password': (context) => const ForgotPasswordScreen(),
        '/otp-reset': (context) => const OtpResetScreen(),
        '/home': (context) => const HomeScreen(),
      },
    );
  }
}
