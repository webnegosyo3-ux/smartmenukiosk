# SmartMenu Kiosk - Quick Start Guide

Get SmartMenu Kiosk up and running in minutes.

## 5-Minute Setup

### Prerequisites
- Flutter SDK installed ([get Flutter](https://flutter.dev/docs/get-started/install))
- Device or emulator ready
- Basic command line knowledge

### Steps

1. **Get Dependencies**
   ```bash
   cd smartmenukiosk
   flutter pub get
   ```

2. **Run on Device/Emulator**
   ```bash
   # Android
   flutter run
   
   # iOS
   flutter run
   
   # Windows
   flutter run -d windows
   ```

3. **Build for Release**
   ```bash
   # Android APK
   flutter build apk --release
   
   # iOS
   flutter build ios --release
   
   # Windows
   flutter build windows --release
   ```

## First App Run

### Welcome Screen
1. App loads with device selection
2. Tap your device type (Android/iOS/Windows)
3. Click next or enter URL

### URL Configuration
1. Enter website URL (e.g., `https://smartmenu.example.com`)
2. Optionally tap "Test Link" to preview
3. Tap "Continue to Kiosk Mode"

### Walkthrough
1. View 4-step tutorial on first setup
2. Tap "Next" to see each step
3. Tap "Done" to complete

### Kiosk Mode
1. See "Ready for Kiosk Mode" screen
2. Tap "Turn On Kiosk Mode"
3. Website displays fullscreen

### Exit
1. Tap close (X) button in app bar
2. Confirm exit in dialog
3. Back to control screen

## Common Tasks

### Change Website URL
1. Tap settings icon (gear) in app bar
2. Select "Change URL"
3. Enter new URL and confirm

### Change Device Type
1. Tap settings icon in app bar
2. Select "Change Device"
3. Select new device type

### Test WebView
1. Use "Test Link" button on URL screen
2. Website opens in browser for preview

### Reset App
1. Settings > "Change Device"
2. App resets to welcome screen

## Platform-Specific Setup

### Android

**Minimum Requirements:**
- Android 5.0+ (API 21)
- 50MB free space

**Run on Android:**
```bash
# Using emulator
flutter emulators --launch Pixel_4_API_31
flutter run

# Using device
adb devices  # Check connected devices
flutter run
```

**Build APK:**
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### iOS

**Minimum Requirements:**
- iOS 11.0+
- Xcode 12.0+

**Run on iOS:**
```bash
# Using simulator
open -a Simulator
flutter run

# Using device (requires Apple ID)
flutter run
```

**Build for App Store:**
```bash
flutter build ipa --release
# Output: build/ios/iphoneos/
```

### Windows

**Minimum Requirements:**
- Windows 10 Build 19041+
- Visual Studio 2019+ (with C++ tools)

**Run on Windows:**
```bash
flutter run -d windows
```

**Build EXE:**
```bash
flutter build windows --release
# Output: build/windows/runner/Release/smartmenukiosk.exe
```

## Troubleshooting Quick Fixes

### App Won't Start
```bash
flutter clean
flutter pub get
flutter run
```

### WebView Not Loading
1. Check internet connection
2. Verify URL is correct (must start with http:// or https://)
3. Test URL in browser first

### Crashes on Startup
- Run `flutter doctor` to check setup
- Update Flutter: `flutter upgrade`
- Check error logs: `flutter logs`

### Device Not Detected
```bash
# Android
adb devices
adb kill-server
adb start-server
flutter devices

# iOS
xcrun xctrace list devices
```

## Features Overview

| Feature | Android | iOS | Windows |
|---------|---------|-----|---------|
| WebView | ✅ | ✅ | ✅ |
| Fullscreen | ✅ | ✅ | ✅ |
| Lock Mode | ✅ | ⚠️* | ✅ |
| Wake Lock | ✅ | ✅ | ✅ |
| Boot Launch | ✅ | ❌ | ❌ |
| Settings | ✅ | ✅ | ✅ |

*iOS requires manual Guided Access activation

## Configuration Quick Reference

### App Name
- Display: SmartMenu Kiosk
- Android: com.smartmenu.kiosk
- iOS: com.smartmenu.kiosk

### Colors
- Primary: #2E7D32 (Green)
- Background: #FFFFFF (White)
- Text: #000000 (Black)

### Minimum Versions
- Android: API 21 (5.0)
- iOS: 11.0
- Windows: Build 19041

## File Locations

After first run, app creates:
- **Android**: `/data/data/com.smartmenu.kiosk/`
- **iOS**: App Sandbox
- **Windows**: `AppData\Local\smartmenukiosk\`

Stored data:
- Device selection
- Kiosk URL
- Walkthrough status

## Next Steps

1. **For Development**: See [DEVELOPMENT.md](DEVELOPMENT.md)
2. **For Building**: See [BUILD.md](BUILD.md)
3. **For Features**: See [FEATURES.md](FEATURES.md)
4. **For Full Docs**: See [README.md](README.md)

## Support

**Issues?**
1. Check [README.md](README.md) troubleshooting
2. Run `flutter doctor -v`
3. Review logs: `flutter logs`
4. Search GitHub issues
5. Post in Flutter community

## Example URLs to Test

```
https://www.google.com
https://www.wikipedia.org
https://www.github.com
https://localhost:3000  # Local development server
```

## Keyboard Shortcuts (Dev Mode)

While app is running with `flutter run`:
- `r` - Hot reload
- `R` - Hot restart
- `h` - Show help
- `q` - Quit

---

**Ready to build?** Run `flutter build apk --release` for Android!
