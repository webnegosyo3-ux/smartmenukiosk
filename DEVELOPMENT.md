# SmartMenu Kiosk - Development Guide

Complete development setup and contribution guidelines for SmartMenu Kiosk.

## Development Environment Setup

### Prerequisites

- Flutter SDK 3.0.0 or later
- Dart SDK (included with Flutter)
- IDE: VS Code, Android Studio, or IntelliJ IDEA
- Git

### Flutter Installation

1. Download Flutter SDK: https://flutter.dev/docs/get-started/install
2. Add Flutter to PATH
3. Run `flutter doctor` to verify installation

### IDE Setup

#### VS Code
```bash
# Install Flutter extension
# Install Dart extension
# Install Android Studio extension (optional)
```

#### Android Studio
- Automatically configures Flutter and Dart plugins
- Provides built-in device emulator

#### IntelliJ IDEA
- Install Flutter and Dart plugins from plugin marketplace
- Configure Flutter SDK path

### Initial Project Setup

```bash
# Navigate to project directory
cd smartmenukiosk

# Get dependencies
flutter pub get

# Generate required files
flutter pub get

# Run analyzer
flutter analyze

# Format code
dart format lib/ --line-length=100
```

## Project Structure

```
smartmenukiosk/
├── lib/
│   ├── main.dart                          # App entry point
│   ├── providers/
│   │   └── app_state_provider.dart        # State management
│   ├── screens/
│   │   ├── welcome_screen.dart            # Device selection
│   │   ├── kiosk_url_screen.dart          # URL input
│   │   ├── kiosk_mode_screen.dart         # Mode control
│   │   └── walkthrough_screen.dart        # Onboarding
│   ├── widgets/
│   │   ├── device_button.dart             # Reusable button
│   │   └── kiosk_webview.dart             # Web display
│   └── utils/
│       ├── url_validator.dart             # URL validation
│       ├── kiosk_manager.dart             # Platform channel handler
│       └── windows_kiosk.dart             # Windows support
├── android/
│   ├── app/
│   │   ├── build.gradle                   # Android config
│   │   └── src/main/
│   │       ├── AndroidManifest.xml        # Manifest
│   │       └── kotlin/                    # Kotlin code
│   ├── settings.gradle                    # Gradle settings
│   └── local.properties.example           # Local config
├── ios/
│   └── Runner/                            # iOS project
├── windows/
│   ├── runner/                            # Windows executable
│   └── CMakeLists.txt                     # Build config
├── pubspec.yaml                           # Flutter config
├── analysis_options.yaml                  # Linter rules
├── README.md                              # User guide
├── BUILD.md                               # Build instructions
├── FEATURES.md                            # Feature list
└── DEVELOPMENT.md                         # This file
```

## Development Workflow

### Running the App

#### Android (Emulator)
```bash
flutter emulators --launch Pixel_4_API_31
flutter run
```

#### Android (Physical Device)
```bash
# Enable USB debugging on device
# Connect via USB
adb devices  # Verify connection
flutter run
```

#### iOS (Simulator)
```bash
open -a Simulator
flutter run
```

#### iOS (Physical Device)
```bash
# Requires Apple Developer account
# Configure signing in Xcode
flutter run
```

#### Windows
```bash
flutter run -d windows
```

### Hot Reload Development

```bash
# While app is running
flutter run

# In the terminal, press:
# - 'r' for hot reload
# - 'R' for hot restart
# - 'q' to quit
```

### Debugging

#### Console Output
```bash
flutter logs          # Real-time logs
flutter logs -f       # Follow mode
```

#### Debug Mode
```bash
flutter run           # Runs in debug mode by default
flutter run --debug   # Explicit debug mode
```

#### Release Mode (for profiling)
```bash
flutter run --profile
flutter run --release
```

#### Debugger
- VS Code: Automatic breakpoint support
- Android Studio: Built-in debugger
- DevTools: `flutter pub global activate devtools && devtools`

## Code Style & Standards

### Naming Conventions

- **Files**: `snake_case.dart`
- **Classes**: `PascalCase`
- **Functions**: `camelCase`
- **Constants**: `camelCase`
- **Private members**: Leading underscore `_privateMember`

### Formatting

```bash
# Format all Dart files
dart format lib/ --line-length=100

# Check formatting without changes
dart format lib/ --set-exit-if-changed

# Format specific file
dart format lib/main.dart --line-length=100
```

### Linting

```bash
# Analyze code
flutter analyze

# Check specific issues
flutter analyze --watch
```

### Documentation

```dart
/// A brief one-line description.
///
/// More detailed explanation spanning multiple lines.
/// Include usage examples and parameter descriptions.
class MyWidget extends StatelessWidget {
  /// Brief parameter description.
  final String parameter;

  /// Constructor documentation.
  const MyWidget({
    Key? key,
    required this.parameter,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Implementation
  }
}
```

## Testing

### Unit Tests

```dart
// test/utils/url_validator_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:smartmenukiosk/utils/url_validator.dart';

void main() {
  group('UrlValidator', () {
    test('validates valid HTTPS URL', () {
      final result = UrlValidator.validate('https://example.com');
      expect(result['isValid'], true);
    });

    test('rejects invalid URL', () {
      final result = UrlValidator.validate('not a url');
      expect(result['isValid'], false);
    });
  });
}
```

Run tests:
```bash
flutter test
flutter test --verbose
flutter test --coverage
```

### Widget Tests

```dart
// test/widgets/device_button_test.dart
void main() {
  testWidgets('DeviceButton displays label', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: DeviceButton(
          icon: Icons.android,
          label: 'Android',
          isSelected: false,
          onPressed: () {},
        ),
      ),
    );

    expect(find.text('Android'), findsOneWidget);
  });
}
```

### Integration Tests

```dart
// integration_test/app_test.dart
void main() {
  group('SmartMenu Kiosk Integration Tests', () {
    testWidgets('Complete app flow', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Test welcome screen
      expect(find.text('SmartMenu Kiosk'), findsWidgets);
    });
  });
}
```

Run integration tests:
```bash
flutter test integration_test/
```

## Git Workflow

### Branching Strategy

- `main`: Release branch
- `develop`: Development branch
- `feature/*`: New features
- `bugfix/*`: Bug fixes
- `hotfix/*`: Production fixes

### Commit Messages

```
feat: Add device selection screen
fix: Resolve WebView loading issue
docs: Update build instructions
style: Format code according to standards
refactor: Simplify state management
test: Add URL validator tests
```

### Pull Request Process

1. Create feature branch from `develop`
2. Make changes and commit
3. Push to remote
4. Create PR with description
5. Code review
6. Merge to `develop`
7. Create release PR to `main`

## Performance Optimization

### Flutter Performance Best Practices

1. **Use const constructors**: Improves widget tree equality checks
2. **Avoid rebuilds**: Use `RepaintBoundary` and `const` appropriately
3. **Lazy loading**: Load data/widgets only when needed
4. **Asset optimization**: Use compressed images and minimal dependencies
5. **Profile performance**: Use DevTools profiler

### Memory Management

```dart
// Good: Dispose resources
@override
void dispose() {
  _controller.dispose();
  _subscription.cancel();
  super.dispose();
}

// Good: Use FutureBuilder for async operations
FutureBuilder<String>(
  future: _loadData(),
  builder: (context, snapshot) { ... },
)
```

### Build Optimization

- Use `--split-per-abi` for Android to reduce APK size
- Enable ProGuard/R8 for production builds
- Remove unused dependencies regularly

## Troubleshooting Development Issues

### Common Issues & Solutions

#### Hot Reload not working
```bash
flutter clean
flutter pub get
flutter run
```

#### Gradle build failures (Android)
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter run
```

#### Pod issues (iOS)
```bash
cd ios
rm -rf Pods Podfile.lock
pod install
cd ..
flutter clean
flutter run
```

#### Plugin version conflicts
```bash
flutter pub upgrade
# Or specify versions in pubspec.yaml
```

#### DevTools not starting
```bash
dart pub global activate devtools
devtools
```

## Continuous Integration / Continuous Deployment

### GitHub Actions Example

```yaml
name: Flutter CI

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.0.0'
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
      - run: flutter build apk
```

## Contributing Guidelines

1. **Fork the repository**
2. **Create a feature branch**: `git checkout -b feature/my-feature`
3. **Make changes with clear commits**
4. **Follow code style guidelines**
5. **Add tests for new features**
6. **Update documentation**
7. **Submit pull request with description**

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Material Design](https://material.io/design)
- [Flutter Community](https://flutter.dev/community)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)

## Development Tools

### Recommended Extensions (VS Code)

- Flutter
- Dart
- Awesome Flutter Snippets
- Pubspec Assist
- Error Lens
- GitLens

### Recommended Tools

- [DevTools](https://dart.dev/tools/devtools): Performance and debugging
- [Flutterfire CLI](https://github.com/invertase/flutterfire_cli): Firebase setup
- [Mason](https://github.com/felangel/mason): Code generation
- [Riverpod Generator](https://riverpod.dev/docs/concepts/about_codegen): State generation

## Support

For development-related questions:
1. Check Flutter documentation
2. Search GitHub issues
3. Ask on Stack Overflow
4. Post in Flutter community forums
