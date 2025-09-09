# ConsAI - Flutter AI Chat Assistant

## Domain Context
- **Language**: Turkish UI with medical terminology
- **Domain**: Healthcare AI consultation for Turkish medical professionals
- **User Flow**: Onboarding → Profile setup → Consultation Interface
- **Data Focus**: Medical experience levels, work environments, diagnostic capabilities

## Architecture Overview
- **Framework**: Flutter with Material 3 design
- **State Management**: Riverpod for global state, use riverpod with code generation, use local state with StatefulWidget
- **Persistence**: SharedPreferences for onboarding completion and user profile data
- **Navigation**: Named routes with MaterialApp routing
- **Platform Support**: Android, iOS 

## Key Patterns & Conventions

### 1. Routing

```dart
routes: {
  '/main': (context) => const ChatPage(),
  '/onboarding': (context) => const OnboardingPage(),
}
```

### 2. Data Models
- Dont use Dynamic types, use strong typing with nullable fields.

### 3. UI Patterns
- **Theme**: Abstract theming, use `lib/theme/app_theme.dart`. Keep as much styling as possible in the top-level theme.
- **Typography**: Turkish text with medical terminology, use textTheme from app_theme.dart
- **Navigation**: Back/Continue button pattern with validation

### 4. Onboarding Flow Architecture
- **Controller**: `OnboardingPage` manages PageView and shared state
- **Data Flow**: Callback functions pass data up to parent controller
- **State Structure**: `Map<String, dynamic>` for user profile data
- **Persistence**: SharedPreferences with key `'onboarding_completed'`

## Development Workflow

### Setup Commands
```bash
# Add Dependency with following command to ensure the latest version is added
flutter pub add dependency_name
```

### Build & Run
```bash
# Debug mode
flutter run

# If using code-generation, you can  run the code-generator with:
dart run build_runner watch -d
```



