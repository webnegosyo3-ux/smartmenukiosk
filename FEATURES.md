# SmartMenu Kiosk - Features Documentation

## Core Features

### 1. Multi-Platform Support
- **Android**: Full platform support with native Lock Task Mode
- **iOS**: Complete app with Guided Access instructions
- **Windows**: Desktop support with fullscreen windowed mode

### 2. Device Selection
- Welcome screen with platform-specific buttons
- Save device preference locally for future sessions
- Change device type anytime from settings

### 3. Kiosk URL Management
- Input validation for HTTP/HTTPS URLs
- Real-time URL validation feedback
- Test link button to preview URL before activation
- Persistent URL storage using SharedPreferences
- Error messaging for invalid URLs

### 4. WebView Integration
- Full-featured web content display
- JavaScript enabled by default
- Loading indicators during page load
- Error handling and retry functionality
- Support for interactive web content (forms, buttons, etc.)
- Cookie and session persistence

### 5. Kiosk Mode Activation

#### Android-Specific
- **Lock Task Mode**: Pins app to screen, blocks home/recent apps
- **Status Bar Hiding**: Removes system status indicators
- **Navigation Bar Hiding**: Hides Android navigation buttons
- **Wake Lock**: Keeps screen on while active
- **Back Button Blocking**: Prevents accidental app exit
- **Boot Launch**: Optional auto-launch on device restart

#### iOS-Specific
- **Guided Access Setup Instructions**: Step-by-step guide for enabling
- **Screen Pinning**: Instructions for iOS Guided Access
- **Manual Activation**: Triple-click side button to start
- **Full Screen Support**: Works on all iOS devices

#### Windows-Specific
- **Fullscreen Mode**: Borderless fullscreen window
- **Always-on-Top**: Prevents other windows from covering app
- **Window Manager Integration**: Professional window control
- **Assigned Access Support**: Instructions for Windows kiosk mode

### 6. Onboarding Walkthrough
- Swipeable tutorial screens (4 steps)
- Visual representations with icons
- Next/Back/Skip navigation
- Completion tracking with persistence
- Shows only on first kiosk activation

Walkthrough Steps:
1. Welcome to Kiosk Mode
2. Enter Your Website Link
3. Activate Kiosk Mode
4. Using Your Kiosk

### 7. Settings & Configuration
- Access settings via app bar icon
- Change device type
- Change kiosk URL
- Reset app to initial state
- View app version and information

### 8. Local Storage
- **SharedPreferences**: Lightweight persistent storage
- Stored Data:
  - Selected device type
  - Kiosk URL
  - Walkthrough completion status
- Data persists across app sessions
- Easy reset functionality

### 9. Visual Design
- Material Design 3 compliant
- Primary color: #2E7D32 (Material Green)
- Responsive UI for all screen sizes
- Professional modern appearance
- Smooth animations and transitions
- Accessible color contrasts

### 10. Error Handling
- Network error recovery
- Invalid URL handling
- WebView error messages
- Graceful degradation
- User-friendly error messages
- Retry functionality

## Security Features

### Data Protection
- No sensitive data stored unencrypted
- Local-only data storage
- No remote analytics or tracking

### App Security
- Safe navigation with controlled navigation delegates
- Restricted WebView permissions
- Platform-specific security measures

### Android Security
- Proper permission declarations
- Secure activity configuration
- Safe intent filtering

### iOS Security
- Standard iOS security model
- Guided Access framework
- No privileged API usage

## User Experience Features

### Navigation
- Intuitive flow from setup to activation
- Back button navigation in walkthrough
- Settings menu accessibility
- Quick access to important actions

### Feedback
- Loading indicators
- Error messages with actionable solutions
- Success confirmations
- Status updates during mode transitions

### Accessibility
- Material Design contrast guidelines
- Large touch targets (minimum 48x48 dp)
- Clear labeling of all buttons
- Descriptive error messages

## Performance Features

### Optimization
- Lightweight asset loading
- Efficient state management with Provider
- Minimal plugin dependencies
- Fast startup time
- Memory-efficient WebView usage

### Battery Life
- Optional wake lock (can be disabled)
- Efficient screen management
- Minimal background processes

## Platform-Specific Features

### Android Exclusive
- Lock Task Mode for true device kiosk
- Boot-time auto-launch capability
- Native navigation hiding
- Full immersive sticky mode support
- Device Admin features (optional)

### iOS Exclusive
- Guided Access integration
- Side button triple-click support
- Full-screen gesture support
- Native accessibility features

### Windows Exclusive
- Multi-monitor support
- Assigned Access integration
- System tray management
- Windows-native window controls

## Configuration Options

### Runtime Configuration
- Device type selection
- Kiosk URL input
- Wake lock toggle (via code)

### Build-Time Configuration
- App name and package ID
- Primary color theme
- Minimum SDK versions
- Target platform versions

## Limitations by Platform

### Android
- Requires device admin access for full lock task
- Some features restricted on certain OEMs
- Root access not required

### iOS
- Cannot programmatically enable Guided Access (iOS limitation)
- Requires manual user activation
- Limited to Guided Access framework capabilities

### Windows
- Limited to desktop devices
- Requires Windows 10 or later
- Some features need admin privileges for full lockdown

## Future Enhancement Possibilities

- Multiple kiosk profile support
- Advanced scheduling
- Remote management capabilities
- Hardware button mapping
- Custom branding/themes
- Multi-screen support
- Analytics and usage tracking
- Automatic URL reload
- Network monitoring
- Device orientation locking
- Audio management

## Compliance & Standards

- **Flutter**: Latest stable version compliant
- **Material Design**: Version 3 compliant
- **Android**: API 21+ support, Material Design compliance
- **iOS**: iOS 11+ support, App Store compliant
- **Windows**: Windows 10+ support, modern design principles

## Customization Guide

### Changing Colors
Edit `main.dart` colorScheme configuration:
```dart
seedColor: const Color(0xFF2E7D32), // Change this hex value
```

### Changing App Name
Update in:
- `pubspec.yaml`: `name: smartmenukiosk`
- `android/app/build.gradle`: `applicationId`
- `ios/Runner/Info.plist`: `CFBundleName`
- `windows/runner/main.cpp`: Window title

### Adding Branding
Place custom assets in `assets/images/`:
- `logo.png`: Custom logo
- `icon.png`: App icon
- `splash.png`: Splash screen

Then update widget imports to use custom assets.
