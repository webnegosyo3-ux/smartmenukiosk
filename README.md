# SmartMenu Kiosk

A cross-platform kiosk launcher app built with Flutter. Transform your device (Android, iOS, or Windows) into a dedicated kiosk experience for displaying web-based menus and applications.

## Features

- **Multi-platform support**: Android, iOS, and Windows
- **WebView integration**: Display any website fullscreen
- **Kiosk mode**: Lock device into single-app mode
- **Wake lock**: Keep screen on while in kiosk mode
- **Platform-specific features**:
  - **Android**: Lock Task Mode, navigation bar hiding, boot launch support
  - **iOS**: Guided Access instructions and setup
  - **Windows**: Fullscreen windowed mode, Assigned Access support
- **User walkthrough**: Interactive onboarding tutorial
- **Local storage**: Save device type and kiosk URL using SharedPreferences

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or later)
- Android SDK (for Android builds)
- Xcode (for iOS builds)
- Visual Studio or Visual Studio Code (for Windows builds)

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd smartmenukiosk
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

## Building

### Android APK

```bash
flutter build apk --release
```

The APK will be generated at: `build/app/outputs/flutter-apk/app-release.apk`

### iOS

```bash
flutter build ios --release
```

### Windows

```bash
flutter build windows --release
```

## Configuration

### App Identity

- **Display Name**: SmartMenu Kiosk
- **Android Package**: com.smartmenu.kiosk
- **iOS Bundle ID**: com.smartmenu.kiosk
- **Primary Color**: #2E7D32 (Material Green)

### Permissions

#### Android
- `INTERNET`: For WebView access
- `WAKE_LOCK`: To keep screen on
- `RECEIVE_BOOT_COMPLETED`: For launch on boot
- `REORDER_TASKS`: For lock task mode

#### iOS
- Network access via NSLocalNetworkUsageDescription
- Camera access (if needed by web content)
- Microphone access (if needed by web content)

## App Flow

1. **Welcome Screen**: Select device type (Android, iOS, Windows)
2. **Kiosk URL Screen**: Enter the website URL to display
3. **Walkthrough**: Interactive tutorial on first launch
4. **Kiosk Mode Screen**: Main control panel to activate kiosk
5. **WebView**: Full-screen website display

## Platform-Specific Behavior

### Android

- Enters Lock Task Mode when activated
- Navigation buttons hidden automatically
- Status bar hidden in fullscreen
- Home button blocked during kiosk mode
- Optional "Launch on Boot" to auto-start app

To unlock (requires physical access):
- Settings > App Permission > SmartMenu Kiosk > Reset Kiosk Mode
- Or restart device

### iOS

Guided Access must be manually enabled:
1. Open Settings > Accessibility > Guided Access
2. Enable the toggle
3. Triple-click the side/home button to activate in app
4. Triple-click again to exit

### Windows

- Full-screen borderless window mode
- Always-on-top to prevent other applications from taking focus
- For true kiosk lockdown, enable Windows Assigned Access:
  1. Settings > Accounts > Other Users
  2. Create a kiosk account
  3. Right-click SmartMenu Kiosk > Assigned Access Options

## Development

### Project Structure

```
smartmenukiosk/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── providers/
│   │   └── app_state_provider.dart
│   ├── screens/
│   │   ├── welcome_screen.dart
│   │   ├── kiosk_url_screen.dart
│   │   ├── kiosk_mode_screen.dart
│   │   └── walkthrough_screen.dart
│   ├── widgets/
│   │   ├── device_button.dart
│   │   └── kiosk_webview.dart
│   └── utils/
│       ├── url_validator.dart
│       ├── kiosk_manager.dart
│       └── windows_kiosk.dart
├── android/
│   ├── app/
│   │   └── src/main/
│   │       ├── AndroidManifest.xml
│   │       └── kotlin/com/smartmenu/kiosk/
│   │           ├── MainActivity.kt
│   │           └── BootReceiver.kt
├── ios/
│   └── Runner/
│       ├── Info.plist
│       └── GeneratedPluginRegistrant.swift
└── windows/
    └── runner/
        └── main.cpp
```

## Troubleshooting

### Android Lock Task Mode not working

Ensure the app has the required permissions:
1. Open Settings > Apps > SmartMenu Kiosk
2. Permissions > ensure all required permissions are granted
3. Advanced > Device admin apps (if applicable)

### iOS Guided Access not activating

Manual steps required:
1. Settings > Accessibility > Guided Access > Enable
2. When in app, triple-click side button
3. Swipe from top to bottom to exit

### Windows fullscreen mode issues

If the app doesn't go fullscreen:
1. Ensure window_manager plugin is properly initialized
2. Check Windows compatibility (Windows 10 or later)
3. Verify GPU drivers are up to date

## License

This project is licensed under the MIT License - see LICENSE file for details.

## Support

For issues and feature requests, please open an issue on the repository.
