# ConsAI - Flutter AI Chat Assistant

A starter AI Chat application built with Flutter AI Toolkit that provides an intuitive interface to interact with Google's Gemini AI.

## Features

- 🤖 **AI-Powered Chat**: Powered by Google Gemini AI
- 💬 **Multi-turn Conversations**: Maintains context across interactions
- 🔄 **Streaming Responses**: Real-time response display
- 🎨 **Modern UI**: Clean Material Design 3 interface
- 📱 **Cross-Platform**: Works on Android, iOS, web, and macOS

## Prerequisites

- Flutter SDK 3.8.1 or higher
- Dart SDK
- A Google Gemini API key from [Google AI Studio](https://aistudio.google.com/app/apikey)

## Setup Instructions

### 1. Clone and Install Dependencies

```bash
# Clone the repository (if applicable)
# Navigate to the project directory
cd consai

# Install dependencies
flutter pub get
```

### 2. Configure Gemini API Key

1. Get your API key from [Google AI Studio](https://aistudio.google.com/app/apikey)
2. Open `lib/config/gemini_api_key.dart`
3. Replace `YOUR_GEMINI_API_KEY_HERE` with your actual API key:

```dart
const String geminiApiKey = 'your-actual-api-key-here';
```

⚠️ **Security Note**: Never commit your API key to version control. Consider adding `lib/config/gemini_api_key.dart` to your `.gitignore` file.

### 3. Run the Application

```bash
# For debug mode
flutter run

# For specific platform
flutter run -d chrome  # Web
flutter run -d macos   # macOS
flutter run -d android # Android
flutter run -d ios     # iOS
```

## Project Structure

```
lib/
├── main.dart                 # Main app entry point
├── config/
│   └── gemini_api_key.dart  # API key configuration
└── ...
```

## Key Components

- **ConsAIApp**: Main application widget with Material Design 3 theming
- **ChatPage**: Main chat interface using `LlmChatView`
- **ApiKeyConfigurationPage**: Setup guide for API key configuration
- **GeminiProvider**: Connects Gemini AI to the chat interface

## Flutter AI Toolkit Features Used

- `LlmChatView`: Main chat interface widget
- `GeminiProvider`: Gemini AI integration
- Welcome messages and streaming responses
- Material Design 3 styling

## Customization

### Changing the AI Model

You can switch to different Gemini models by modifying the model parameter in `main.dart`:

```dart
model: GenerativeModel(
  model: 'gemini-1.5-pro', // or other available models
  apiKey: geminiApiKey,
),
```

### Styling the Chat Interface

The app uses Material Design 3 with a blue color scheme. You can customize the theme in the `ConsAIApp` widget.

## Permissions

The app includes necessary permissions for:

- **Android**: Internet access in `AndroidManifest.xml`
- **macOS**: Network client access in entitlements files

## Troubleshooting

### API Key Issues
- Ensure your API key is valid and has proper permissions
- Check that you've replaced the placeholder in `gemini_api_key.dart`

### Network Issues
- Verify internet connectivity
- Check firewall settings
- Ensure proper platform permissions are set

### Package Issues
- Run `flutter clean && flutter pub get`
- Update Flutter SDK if needed: `flutter upgrade`

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is provided as a starter template. Please refer to the Flutter AI Toolkit and Google Generative AI package licenses for their respective terms.

## Useful Links

- [Flutter AI Toolkit Documentation](https://docs.flutter.dev/ai-toolkit)
- [Google AI Studio](https://aistudio.google.com/)
- [Gemini API Documentation](https://ai.google.dev/docs)
- [Flutter Documentation](https://docs.flutter.dev/)

## Support

For issues related to:
- Flutter AI Toolkit: [GitHub Issues](https://github.com/flutter/ai/issues)
- Flutter Framework: [Flutter Community](https://flutter.dev/community)
- Gemini API: [Google AI Developer Community](https://ai.google.dev/)
