import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';
import '../widgets/kiosk_webview.dart';
import '../utils/kiosk_manager.dart';

class KioskModeScreen extends StatefulWidget {
  const KioskModeScreen({Key? key}) : super(key: key);

  @override
  State<KioskModeScreen> createState() => _KioskModeScreenState();
}

class _KioskModeScreenState extends State<KioskModeScreen> {
  final KioskManager _kioskManager = KioskManager();

  @override
  void initState() {
    super.initState();
    _activateLockTask();
  }

  Future<void> _activateLockTask() async {
    try {
      await _kioskManager.activateLockTask();
    } catch (e) {
      debugPrint('Lock task activation skipped: $e');
    }
  }

  Future<void> _exitKiosk() async {
    try {
      await _kioskManager.stopLockTask();
    } catch (e) {
      debugPrint('Lock task exit skipped: $e');
    }
    if (mounted) {
      final appState = context.read<AppStateProvider>();
      appState.setKioskModeActive(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppStateProvider>(
      builder: (context, appState, _) {
        return KioskWebView(
          url: appState.kioskUrl,
          onExit: _exitKiosk,
        );
      },
    );
  }
}
