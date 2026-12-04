# SmartMenu Kiosk - Build Guide

Complete instructions for building SmartMenu Kiosk for Android, iOS, and Windows platforms.

## Prerequisites

### General
- Flutter SDK 3.0.0 or later
- Dart SDK (included with Flutter)
- Git

### Android
- Android SDK (API 21+)
- Android NDK
- Java Development Kit (JDK) 8 or later
- Android Studio or command-line tools

### iOS
- macOS 10.15 or later
- Xcode 12.0 or later
- CocoaPods
- Apple Developer Account (for release builds)

### Windows
- Windows 10 or later
- Visual Studio 2019 or later (Community edition is sufficient)
- Windows SDK

## Setup

### 1. Clone and prepare the project

```bash
cd smartmenukiosk
flutter pub get
flutter clean
```

### 2. Verify Flutter setup

```bash
flutter doctor
```

Ensure all required components are installed before proceeding.

## Building for Android

### APK Build (Recommended for Testing)

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

Install on device:
```bash
flutter install build/app/outputs/flutter-apk/app-release.apk
```

### AAB Build (For Google Play Store)

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

### Debug APK

```bash
flutter build apk --debug
```

### Configuration Notes

- **Minimum SDK**: 21 (Android 5.0)
- **Target SDK**: 34 (Android 14)
- **Package Name**: com.smartmenu.kiosk
- **App Label**: SmartMenu Kiosk

### Keystore Setup (for signing)

For release builds, create a signing keystore:

```bash
keytool -genkey -v -keystore ~/smartmenu.keystore -keyalg RSA -keysize 2048 -validity 10000 -alias smartmenu
```

Create `android/key.properties`:

```properties
storePassword=<your_keystore_password>
keyPassword=<your_key_password>
keyAlias=smartmenu
storeFile=/path/to/smartmenu.keystore
```

## Building for iOS

### Prerequisites

```bash
pod repo update
```

### Build for Simulator

```bash
flutter build ios --simulator
```

### Build for Device

```bash
flutter build ios --release
```

Output: `build/ios/iphoneos/Runner.app`

### Create IPA for App Store

```bash
flutter build ipa --release
```

### Configuration Notes

- **Bundle ID**: com.smartmenu.kiosk
- **Display Name**: SmartMenu Kiosk
- **Minimum iOS Version**: 11.0
- **Supported Orientations**: All

### App Store Deployment

1. Create App on App Store Connect
2. Update build version in Xcode:
   ```
   ios/Runner.xcodeproj/project.pbxproj
   ```
3. Build and upload:
   ```bash
   flutter build ipa --release
   xcrun altool --upload-app -f build/ios/iphoneos/*.ipa -t ios -u <your-apple-id> -p <app-specific-password>
   ```

## Building for Windows

### Build Release

```bash
flutter build windows --release
```

Output: `build/windows/runner/Release/`

### Build Debug

```bash
flutter build windows --debug
```

### MSIX Package (for Microsoft Store)

```bash
flutter pub add msix
flutter pub run msix:create
```

Output: `build/windows/runner/Release/smartmenukiosk.msix`

### Configuration Notes

- **Window Title**: SmartMenu Kiosk
- **Supported Architectures**: x64, ARM64
- **Windows Version**: Windows 10 (19041) or later

## Troubleshooting

### Common Build Issues

#### Android: Gradle build fails

```bash
flutter clean
rm -rf android/.gradle
flutter build apk --release
```

#### iOS: Pod dependency issues

```bash
cd ios
rm -rf Pods
rm Podfile.lock
pod install
cd ..
flutter build ios --release
```

#### Windows: MSVC compiler not found

Ensure Visual Studio with C++ development tools is installed:
1. Run Visual Studio Installer
2. Add "Desktop development with C++" workload
3. Install required components

### Debugging Build Output

For verbose output during build:

```bash
# Android
flutter build apk --verbose

# iOS
flutter build ios --verbose

# Windows
flutter build windows --verbose
```

### Platform-Specific Logs

**Android**: `flutter logs`
**iOS**: `flutter logs` or Xcode Console
**Windows**: Check `build/windows/runner/Release/logs/`

## Testing Before Release

### Unit Tests

```bash
flutter test
```

### Device Testing

```bash
# Android
flutter install --release
adb shell am start -n com.smartmenu.kiosk/.MainActivity

# iOS
flutter run --release

# Windows
flutter run --release
```

### Test Scenarios

1. **Welcome Screen**: Verify device selection works correctly
2. **URL Input**: Test with valid/invalid URLs
3. **Kiosk Mode**: Confirm fullscreen activation
4. **WebView**: Test website loading and interaction
5. **Exit Functionality**: Verify exit button works
6. **Platform-Specific**: Test lock task (Android), Guided Access (iOS), fullscreen (Windows)

## Release Checklist

- [ ] Update version in `pubspec.yaml`
- [ ] Update build number in platform-specific files
- [ ] Run all tests: `flutter test`
- [ ] Test on physical devices
- [ ] Build release APK/AAB for Android
- [ ] Build IPA for iOS
- [ ] Build MSIX for Windows
- [ ] Update changelog
- [ ] Tag release in git
- [ ] Upload to respective app stores

## Code Signing

### Android

Keystore is configured via `android/key.properties`

### iOS

Signing is configured via Xcode signing settings or `ios/Podfile`

### Windows

Signing requires Windows SDK signing tools

## Performance Optimization

### Android

- Build with ProGuard/R8: Included in release builds
- Optimize assets in `pubspec.yaml`

### iOS

- Strip unused code with bitcode
- Optimize app thinning

### Windows

- Use Release configuration
- Enable optimization in MSIX package

## Support

For build issues:
1. Check Flutter doctor: `flutter doctor -v`
2. Review build output: Use `--verbose` flag
3. Clear caches: `flutter clean` and platform-specific cleaning
4. Consult Flutter documentation: https://flutter.dev/docs
