import 'package:consai/onboarding/pages/completion_page.dart';
import 'package:consai/onboarding/pages/diagnostic_capabilities_page.dart';
import 'package:consai/onboarding/pages/institution_level_page.dart';
import 'package:consai/onboarding/pages/preferences_page.dart';
import 'package:consai/onboarding/pages/user_profile_page.dart';
import 'package:consai/onboarding/pages/welcome_page.dart';
import 'package:consai/theme/app_theme.dart';
import 'package:consai/user/app_user.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  late PageController _pageController;
  int _currentPage = 0;
  final int _totalPages = 6;

  // User data collected during onboarding
  final Map<String, dynamic> _userData = {};

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _updateUserData(String key, dynamic value) {
    setState(() {
      _userData[key] = value;
    });
  }

  Future<void> _completeOnboarding() async {
    // Create AppUser from collected data
    final user = AppUser(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _userData['title'] as UserTitle?,
      experience: _userData['experience'] as WorkExperience?,
      workArea: _userData['workArea'] as WorkArea?,
      institutionLevel: _userData['institutionLevel'] as InstitutionLevel?,
      diagnosticCapabilities:
          _userData['diagnosticCapabilities'] as Set<DiagnosticCapability>? ??
          {},
      responseDetailLevel:
          _userData['responseDetailLevel'] as ResponseDetailLevel? ??
          ResponseDetailLevel.orta,
      recommendationApproach:
          _userData['recommendationApproach'] as RecommendationApproach? ??
          RecommendationApproach.dengeli,
      useMedicalTerminology:
          _userData['useMedicalTerminology'] as bool? ?? true,
      includePatientExplanations:
          _userData['includePatientExplanations'] as bool? ?? false,
      createdAt: DateTime.now(),
    );

    // Update Riverpod state
    ref.read(currentUserProvider.notifier).updateUser(user);

    // Save to SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_completed', true);
    await prefs.setString('user_data', user.toJson().toString());

    // Navigate to main app
    if (mounted) {
      Navigator.of(context).pushReplacementNamed('/main');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            _buildProgressIndicator(),

            // Page content
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                children: [
                  WelcomePage(onNext: _nextPage),
                  UserProfilePage(
                    userData: _userData,
                    onDataUpdate: _updateUserData,
                    onNext: _nextPage,
                    onPrevious: _previousPage,
                  ),
                  InstitutionLevelPage(
                    userData: _userData,
                    onDataUpdate: _updateUserData,
                    onNext: _nextPage,
                    onPrevious: _previousPage,
                  ),
                  DiagnosticCapabilitiesPage(
                    userData: _userData,
                    onDataUpdate: _updateUserData,
                    onNext: _nextPage,
                    onPrevious: _previousPage,
                  ),
                  PreferencesPage(
                    userData: _userData,
                    onDataUpdate: _updateUserData,
                    onNext: _nextPage,
                    onPrevious: _previousPage,
                  ),
                  CompletionPage(
                    userData: _userData,
                    onComplete: _completeOnboarding,
                    onPrevious: _previousPage,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingM),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                '${_currentPage + 1} / $_totalPages',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: AppTheme.textSecondary),
              ),
              const Spacer(),
              if (_currentPage > 0)
                IconButton(
                  onPressed: _previousPage,
                  icon: const Icon(Icons.arrow_back),
                  iconSize: 20,
                ),
            ],
          ),

          LinearProgressIndicator(
            value: (_currentPage + 1) / _totalPages,
            backgroundColor: AppTheme.borderColor,
            valueColor: const AlwaysStoppedAnimation<Color>(
              AppTheme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
