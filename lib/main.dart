import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'presentation/screens/landing_page.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/register_screen.dart';
import 'presentation/screens/dashboard_screen.dart';
import 'presentation/providers/auth_provider.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(authProvider.notifier).checkAuthStatus();
    });

    final authState = ref.watch(authProvider);
    
    return MaterialApp(
      title: 'Digital Estate',
      theme: ThemeData(
        primaryColor: const Color(0xFF00B4D8),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF0A1A2F),
          elevation: 0,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: authState.user != null ? const DashboardScreen() : const LandingPage(),
    );
  }
}