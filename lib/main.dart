import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/user_provider.dart';
import 'screens/onboarding/welcome_screen.dart';
import 'screens/onboarding/signup_screen.dart';
import 'screens/onboarding/focus_selection_screen.dart';
import 'screens/home/landing_page.dart';
import 'screens/simulators/income_tax_simulator.dart';
import 'utils/theme.dart';
import 'screens/simulators/gst_simulator.dart';

// Hello there stranger looking at my code, if you dont understand any part please dont hesitate to contact me 
// at notapoorvbhardwaj@gmail.com

void main() {
  runApp(const KarfiApp());
}

class KarfiApp extends StatelessWidget {
  const KarfiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserProvider()..initialize(),
      child: MaterialApp(
        title: 'Karfi',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const AppInitializer(),
        routes: {
          '/welcome': (context) => const WelcomeScreen(),
          '/signup': (context) => SignupScreen(),
          '/focus-selection': (context) => const FocusSelectionScreen(),
          '/home': (context) => const LandingPage(),
          '/income-tax-simulator': (context) => const IncomeTaxSimulator(),
          '/gst-simulator': (context) => const GSTSimulator(),
        },
      ),
    );
  }
}

class AppInitializer extends StatelessWidget {
  const AppInitializer({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        // Show loading screen while checking for saved profile
        if (userProvider.isLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        
        // If user has a profile, go to home
        // Otherwise, show welcome screen
        if (userProvider.hasProfile) {
          return const LandingPage();
        } else {
          return const WelcomeScreen();
        }
      },
    );
  }
}
