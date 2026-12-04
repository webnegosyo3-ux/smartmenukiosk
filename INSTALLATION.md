# SmartMenu Kiosk - Complete Installation Guide

Comprehensive installation and setup instructions for SmartMenu Kiosk.

## Overview

SmartMenu Kiosk is a Flutter application that works across Android, iOS, and Windows. This guide covers complete setup from scratch to building your first APK.

## Prerequisites

### System Requirements

**Windows/Mac/Linux:**
- 64-bit operating system
- 2GB RAM minimum (4GB recommended)
- 2GB free disk space

**For Android Development:**
- Android SDK (API 21+)
- Android NDK
- Java Development Kit (JDK) 8 or later
- 500MB free space

**For iOS Development (macOS only):**
- Xcode 12.0 or later
- CocoaPods
- 2GB free space

**For Windows Development:**
- Visual Studio 2019 or later (Community edition OK)
- Windows SDK
- C++ build tools

## Step 1: Install Flutter

### Windows

1. Download Flutter SDK from https://flutter.dev/docs/get-started/install/windows
2. Extract to a folder (e.g., `C:\flutter`)
3. Add Flutter to PATH:
   - Right-click "This PC" → Properties
   - Advanced system settings → Environment Variables
   - New User Variable: `FLUTTER_HOME = C:\flutter\bin`
   - Edit PATH: Add `%FLUTTER_HOME%`
4. Restart terminal/CMD
5. Verify: `flutter --version`

### macOS

```bash
# Using Homebrew
brew install flutter

# Or download manually from https://flutter.dev/docs/get-started/install/macos
# Extract and add to PATH in ~/.zshrc or ~/.bash_profile
export PATH="$HOME/flutter/bin:$PATH"

# Verify
flutter --version
```

### Linux

```bash
# Download
wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_[version]-stable.tar.xz

# Extract
tar xf flutter_linux_[version]-stable.tar.xz

# Add to PATH in ~/.bashrc
export PATH="$HOME/flutter/bin:$PATH"

# Verify
flutter --version
```

## Step 2: Install Dependencies

### Check System Setup

```bash
flutter doctor
```

This command checks all dependencies. Address any warnings.

### For Android

```bash
# Install Android SDK
# Download Android Studio or use command-line tools

flutter doctor --android-licenses
# Accept all licenses
```

### For iOS (macOS only)

```bash
# Install Xcode Command Line Tools
xcode-select --install

# Install CocoaPods
sudo gem install cocoapods
```

### For Windows

```bash
# Download Visual Studio 2019+ Community edition
# During installation, select "Desktop development with C++"
# This installs Windows SDK and compiler
```

## Step 3: Clone/Setup Project

### From Repository

```bash
# Clone repository
git clone <repository-url> smartmenukiosk
cd smartmenukiosk

# Or if downloading as ZIP
# Extract ZIP and navigate to folder
cd smartmenukiosk
```

### Local Setup

```bash
# Get Flutter dependencies
flutter pub get

# Generate required files
flutter pub get

# Verify setup
flutter doctor

# Run analyzer
flutter analyze
```

## Step 4: Configure Platform-Specific Requirements

### Android Setup

1. Create `android/local.properties`:
   ```properties
   sdk.dir=/path/to/android/sdk
   flutter.sdk=/path/to/flutter
   ```

   On Windows (example):
   ```properties
   sdk.dir=C:\\Users\\YourName\\AppData\\Local\\Android\\sdk
   flutter.sdk=C:\\flutter
   ```

2. Verify Android setup:
   ```bash
   flutter doctor -v
   ```

### iOS Setup (macOS only)

```bash
# Navigate to iOS directory
cd ios

# Install pods
pod install

# Return to project root
cd ..
```

### Windows Setup

1. Ensure Visual Studio 2019+ is installed with C++ tools
2. No additional configuration needed

## Step 5: Verify Installation

### Complete Check

```bash
flutter doctor -v
```

Should show:
- ✓ Flutter (version 3.0.0 or later)
- ✓ Dart (included)
- ✓ Android SDK
- ✓ IDE or Editor
- ✓ Connected devices (or emulator)

### Quick Test Build

```bash
# Test build (dry run)
flutter build apk --dry-run

# Or iOS
flutter build ios --dry-run

# Or Windows
flutter build windows --dry-run
```

## Step 6: Set Up Emulator/Device

### Android Emulator (Windows/Mac/Linux)

```bash
# List available emulators
flutter emulators

# Launch emulator
flutter emulators --launch <emulator-name>

# Or use Android Studio: AVD Manager
```

### Android Physical Device

1. Enable Developer Mode:
   - Settings → About → Tap Build Number 7 times
   - Settings → System → Developer Options → USB Debugging

2. Connect via USB
3. Trust computer on device prompt
4. Verify: `adb devices`

### iOS Simulator (macOS only)

```bash
# Open simulator
open -a Simulator

# Or use Xcode
open -a Xcode
```

### iOS Physical Device

1. Connect via USB
2. Trust computer on device
3. Requires Apple Developer account for first-time
4. Configure signing in Xcode

### Windows Desktop

No emulator needed. App runs on host system.

## Step 7: Run the Application

### First Run

```bash
# Run with connected device/emulator
flutter run

# Or specify device
flutter run -d <device-id>

# Check available devices
flutter devices
```

### Hot Reload During Development

While `flutter run` is active:
- Press `r` to hot reload
- Press `R` for hot restart
- Press `h` for help
- Press `q` to quit

### Run in Release Mode

```bash
flutter run --release
```

## Step 8: Build for Release

### Android APK (Most Common)

```bash
# Clean build
flutter clean

# Generate release APK
flutter build apk --release

# Output location
# build/app/outputs/flutter-apk/app-release.apk
```

### Android AAB (For Google Play)

```bash
flutter build appbundle --release

# Output location
# build/app/outputs/bundle/release/app-release.aab
```

### iOS IPA

```bash
flutter build ios --release

# Output location
# build/ios/iphoneos/

# Or create IPA
flutter build ipa --release
```

### Windows EXE

```bash
flutter build windows --release

# Output location
# build/windows/runner/Release/

# Optional: Create MSIX package
flutter pub add msix
flutter pub run msix:create
```

## Step 9: Install on Device

### Android

```bash
# Install APK on connected device
adb install build/app/outputs/flutter-apk/app-release.apk

# Or using Flutter
flutter install build/app/outputs/flutter-apk/app-release.apk
```

### iOS

```bash
# Requires Xcode
open ios/Runner.xcworkspace

# Or via terminal (requires signing setup)
flutter install --release
```

### Windows

```bash
# Run the EXE directly
build/windows/runner/Release/smartmenukiosk.exe

# Or use flutter
flutter run -d windows --release
```

## Troubleshooting Installation

### "Flutter not found"

```bash
# Add Flutter to PATH and restart terminal
# Windows: Restart PowerShell/CMD after PATH change
# Mac/Linux: source ~/.bashrc or source ~/.zshrc
```

### "Android SDK not found"

```bash
# Set manually
flutter config --android-sdk /path/to/android/sdk

# Or create android/local.properties:
sdk.dir=/path/to/android/sdk
```

### "Gradle build failed"

```bash
# Clean and retry
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter build apk --verbose
```

### "iOS pods failed"

```bash
cd ios
rm -rf Pods Podfile.lock
pod install
cd ..
flutter clean
flutter run
```

### "Emulator not starting"

```bash
# Restart ADB server
adb kill-server
adb start-server

# Or launch emulator directly
emulator -avd <emulator-name>
```

### "Device not detected"

```bash
# Android
adb devices -l  # Check if device shows

# iOS
xcrun xctrace list devices
```

## Verification Checklist

- [ ] Flutter installed and in PATH
- [ ] All `flutter doctor` checks passed
- [ ] Android SDK configured (if building Android)
- [ ] Xcode installed (if on macOS)
- [ ] Visual Studio with C++ (if building Windows)
- [ ] Project dependencies installed (`flutter pub get`)
- [ ] Emulator or device connected
- [ ] `flutter run` successful
- [ ] Release build successful

## Quick Reference Commands

```bash
# Setup
flutter pub get              # Install dependencies
flutter pub upgrade          # Upgrade dependencies

# Development
flutter run                  # Run app
flutter run --debug          # Debug mode
flutter run --release        # Release mode
flutter run -d <device>      # Specific device

# Analysis
flutter analyze              # Lint check
dart format lib/             # Format code
flutter test                 # Run tests

# Building
flutter build apk            # Debug APK
flutter build apk --release  # Release APK
flutter build appbundle      # AAB for Play Store
flutter build ios            # iOS build
flutter build ipa            # iOS IPA
flutter build windows        # Windows EXE

# Maintenance
flutter clean                # Clean build
flutter doctor               # Check setup
flutter devices              # List devices
flutter logs                 # View logs
```

## Post-Installation Setup

### Configure IDE

**VS Code:**
1. Install Flutter extension
2. Install Dart extension
3. Create `.vscode/launch.json` for debugging

**Android Studio:**
1. Install Flutter plugin
2. Create Android Virtual Device (AVD)
3. Configure device

**IntelliJ IDEA:**
1. Install Flutter plugin
2. Configure SDK paths
3. Set up run configurations

### Add Version Control

```bash
git init
git add .
git commit -m "Initial SmartMenu Kiosk project"
```

### Create .env for Local Configuration

```bash
# .env.local (not tracked by git)
KIOSK_API_URL=https://api.example.com
DEBUG_MODE=true
```

## Next Steps

1. **Quick Start**: See [QUICKSTART.md](QUICKSTART.md)
2. **Development**: See [DEVELOPMENT.md](DEVELOPMENT.md)
3. **Building**: See [BUILD.md](BUILD.md)
4. **Features**: See [FEATURES.md](FEATURES.md)

## Support

**Issues during installation?**

1. Run `flutter doctor -v` for detailed diagnostics
2. Check platform-specific error messages
3. Review [BUILD.md](BUILD.md) troubleshooting section
4. Check Flutter documentation: https://flutter.dev
5. Post on Flutter community forums

## System-Specific Tips

### Windows
- Use PowerShell or Windows Terminal (better than CMD)
- Ensure Windows Defender doesn't interfere with builds
- SDK paths: Use backslashes or forward slashes consistently

### macOS
- May need to accept Xcode license: `sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer`
- CocoaPods: Use `sudo gem install cocoapods` if needed

### Linux
- Some packages may need: `sudo apt-get install libglu1-mesa`
- Chrome/Chromium required for web development

## Performance Optimization

### Faster Builds
- Use `--split-per-abi` for Android (smaller APK)
- Use `--fast-start` for iOS (faster initial launch)
- Use `--no-build-cache` to clear cached builds

### Faster Development
- Use hot reload (`r` key)
- Keep emulator/device running
- Use `-t` to target specific file

## Security Best Practices

1. Never commit `local.properties` or `.env` files with secrets
2. Use `.gitignore` to exclude sensitive files
3. Keep dependencies updated: `flutter pub upgrade`
4. Use signed builds for release: See [BUILD.md](BUILD.md)

## Learning Resources

- [Flutter Official Docs](https://flutter.dev/docs)
- [Dart Language Guide](https://dart.dev/guides)
- [Material Design](https://material.io/design)
- [Flutter Community](https://flutter.dev/community)
- [Stack Overflow - Flutter Tag](https://stackoverflow.com/questions/tagged/flutter)

---

**Installation Status**: Ready to Build ✅

After completing these steps, you're ready to:
- Run the app: `flutter run`
- Build release APK: `flutter build apk --release`
- Deploy to device or store

For detailed build instructions, see [BUILD.md](BUILD.md).
