import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io' show Platform;
import '../providers/app_state_provider.dart';
import '../widgets/kiosk_webview.dart';
import '../utils/kiosk_manager.dart';

class KioskModeScreen extends StatefulWidget {
  const KioskModeScreen({Key? key}) : super(key: key);

  @override
  State<KioskModeScreen> createState() => _KioskModeScreenState();
}

class _KioskModeScreenState extends State<KioskModeScreen> {
  late KioskManager _kioskManager;
  bool _showInstructions = false;

  @override
  void initState() {
    super.initState();
    _kioskManager = KioskManager();
  }

  Future<void> _activateKioskMode() async {
    final appState = Provider.of<AppStateProvider>(context, listen: false);
    
    try {
      await _kioskManager.activateKioskMode(
        deviceType: appState.selectedDevice,
      );
      
      if (mounted) {
        appState.setKioskModeActive(true);
        setState(() => _showInstructions = false);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  Future<void> _exitKioskMode() async {
    final appState = Provider.of<AppStateProvider>(context, listen: false);
    
    try {
      await _kioskManager.exitKioskMode(
        deviceType: appState.selectedDevice,
      );
      
      if (mounted) {
        appState.setKioskModeActive(false);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppStateProvider>(
      builder: (context, appState, _) {
        if (appState.kioskModeActive) {
          return KioskWebView(
            url: appState.kioskUrl,
            onExit: _exitKioskMode,
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('SmartMenu Kiosk'),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () => _showSettingsMenu(context, appState),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  // Icon
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDC143C).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.lock,
                      size: 60,
                      color: Color(0xFFDC143C),
                    ),
                  ),
                  const SizedBox(height: 40),
                  // Title
                  Text(
                    'Ready for Kiosk Mode',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  // Description
                  Text(
                    'URL: ${appState.kioskUrl}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  // Info box
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDC143C).withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFDC143C).withOpacity(0.2),
                      ),
                    ),
                    child: Text(
                      _getDeviceInfo(appState.selectedDevice),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            height: 1.6,
                          ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  // Main Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _activateKioskMode,
                      icon: const Icon(Icons.fullscreen),
                      label: const Text('Turn On Kiosk Mode'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFDC143C),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _getDeviceInfo(DeviceType device) {
    switch (device) {
      case DeviceType.android:
        return '''Android Kiosk Mode:
• The app will enter fullscreen mode
• Navigation buttons will be hidden
• Home button will be disabled
• You can exit by pressing the settings icon

For full lockdown, enable \"Launch on Boot\" in settings.''';
      case DeviceType.ios:
        return '''iOS Guided Access:
1. Go to Settings > Accessibility > Guided Access
2. Enable Guided Access
3. Triple-click the side button to start
4. Triple-click to exit

The app will help guide you through this process.''';
      case DeviceType.windows:
        return '''Windows Kiosk Mode:
• The app will run fullscreen
• Standard Windows controls will be hidden
• For full lockdown, use Windows Assigned Access

Your device will be ready for kiosk use.''';
    }
  }

  void _showSettingsMenu(BuildContext context, AppStateProvider appState) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Change URL'),
              onTap: () {
                Navigator.pop(context);
                appState.resetToWelcome();
              },
            ),
            ListTile(
              leading: const Icon(Icons.device_other),
              title: const Text('Change Device'),
              onTap: () {
                Navigator.pop(context);
                appState.resetToWelcome();
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About'),
              onTap: () {
                Navigator.pop(context);
                _showAboutDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About SmartMenu Kiosk'),
        content: const Text(
          'SmartMenu Kiosk v1.0.0\n\n'
          'A cross-platform kiosk launcher for smart menu displays.\n\n'
          'Built with Flutter for Android, iOS, and Windows.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
