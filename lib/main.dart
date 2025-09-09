import 'package:consai/consultation/consultation_entry_page.dart';
import 'package:consai/firebase_options.dart';
import 'package:consai/home_page/home_page.dart';
import 'package:consai/onboarding/onboarding_page.dart';
import 'package:consai/theme/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ProviderScope(child: ConsAIApp()));
}

class ConsAIApp extends StatelessWidget {
  const ConsAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ConsAI - AI Chat Assistant',
      theme: AppTheme.theme,

      home: const AppInitializer(),
      routes: {
        '/main': (context) => const HomeScreen(),
        '/onboarding': (context) => const OnboardingPage(),
        '/consultation': (context) => const ConsultationEntryPage(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

class AppInitializer extends StatefulWidget {
  const AppInitializer({super.key});

  @override
  State<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends State<AppInitializer> {
  @override
  void initState() {
    super.initState();
    _checkOnboardingStatus();
  }

  Future<void> _checkOnboardingStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final hasCompletedOnboarding =
        prefs.getBool('onboarding_completed') ?? false;

    if (mounted) {
      if (hasCompletedOnboarding) {
        Navigator.of(context).pushReplacementNamed('/main');
      } else {
        Navigator.of(context).pushReplacementNamed('/onboarding');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
