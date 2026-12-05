import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import '../main.dart';

class KioskWebView extends StatefulWidget {
  final String url;
  final VoidCallback? onExit;

  const KioskWebView({
    super.key,
    required this.url,
    this.onExit,
  });

  @override
  State<KioskWebView> createState() => _KioskWebViewState();
}

class _KioskWebViewState extends State<KioskWebView> {
  late WebViewController _controller;
  bool _isLoading = true;
  String? _errorMessage;

  // Swipe-to-exit detection
  static const int _swipesToExit = 15;
  static const double _minSwipeDistance = 50;
  static const int _swipeTimeoutMs = 3000;
  static const String _exitPassword = 'smartmenuwebnegosyo';

  int _swipeCount = 0;
  int _lastSwipeDirection = 0; // -1 = left, 1 = right, 0 = none
  Offset? _pointerStart;
  DateTime? _lastSwipeTime;
  bool _showSwipeIndicator = false;
  bool _passwordDialogShowing = false;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
    _activateWakeLock();
    _enterFullscreen();
  }

  Future<void> _initializeWebView() async {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            setState(() => _isLoading = true);
          },
          onPageFinished: (String url) {
            setState(() => _isLoading = false);
          },
          onWebResourceError: (WebResourceError error) {
            setState(() {
              _isLoading = false;
              _errorMessage = 'Failed to load: ${error.description}';
            });
          },
          onNavigationRequest: (NavigationRequest request) {
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  Future<void> _activateWakeLock() async {
    try {
      await WakelockPlus.enable();
    } catch (e) {
      debugPrint('Failed to enable wake lock: $e');
    }
  }

  Future<void> _deactivateWakeLock() async {
    try {
      await WakelockPlus.disable();
    } catch (e) {
      debugPrint('Failed to disable wake lock: $e');
    }
  }

  Future<void> _enterFullscreen() async {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  Future<void> _exitFullscreen() async {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
  }

  void _handlePointerDown(PointerDownEvent event) {
    _pointerStart = event.position;
  }

  void _handlePointerUp(PointerUpEvent event) {
    if (_pointerStart == null) return;
    final dx = event.position.dx - _pointerStart!.dx;
    _pointerStart = null;

    // Determine swipe direction
    final int direction;
    if (dx < -_minSwipeDistance) {
      direction = -1; // left swipe
    } else if (dx > _minSwipeDistance) {
      direction = 1; // right swipe
    } else {
      return; // not a swipe
    }

    final now = DateTime.now();

    // Reset the sequence if the user pauses too long between swipes
    if (_lastSwipeTime != null &&
        now.difference(_lastSwipeTime!).inMilliseconds > _swipeTimeoutMs) {
      _swipeCount = 0;
      _lastSwipeDirection = 0;
    }

    // Swipes must alternate direction (left, right, left, right...)
    if (direction == _lastSwipeDirection) {
      return;
    }

    _swipeCount++;
    _lastSwipeDirection = direction;
    _lastSwipeTime = now;

    setState(() => _showSwipeIndicator = true);

    if (_swipeCount >= _swipesToExit) {
      _swipeCount = 0;
      _lastSwipeDirection = 0;
      setState(() => _showSwipeIndicator = false);
      _promptForPassword();
    } else {
      // Hide indicator after a short delay
      Future.delayed(const Duration(milliseconds: 1000), () {
        if (mounted) setState(() => _showSwipeIndicator = false);
      });
    }
  }

  Future<void> _promptForPassword() async {
    if (_passwordDialogShowing) return;
    _passwordDialogShowing = true;

    final controller = TextEditingController();
    bool obscure = true;
    String? errorText;

    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            void trySubmit() {
              if (controller.text.trim() == _exitPassword) {
                Navigator.of(dialogContext).pop(true);
              } else {
                setDialogState(
                  () => errorText = 'Incorrect password. Please try again.',
                );
              }
            }

            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                children: [
                  const Icon(
                    Icons.lock_rounded,
                    color: SmartMenuKioskApp.brandRed,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Exit Kiosk Mode',
                    style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w800,
                      color: SmartMenuKioskApp.brandBlack,
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Enter the password to exit kiosk mode.',
                    style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF666666),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: controller,
                    obscureText: obscure,
                    autofocus: true,
                    keyboardType: TextInputType.visiblePassword,
                    style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w600,
                      color: SmartMenuKioskApp.brandBlack,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Password',
                      errorText: errorText,
                      prefixIcon: const Icon(
                        Icons.key_rounded,
                        color: SmartMenuKioskApp.brandRed,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          obscure
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          color: const Color(0xFF999999),
                        ),
                        onPressed: () =>
                            setDialogState(() => obscure = !obscure),
                      ),
                    ),
                    onSubmitted: (_) => trySubmit(),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: Text(
                    'Cancel',
                    style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF888888),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: trySubmit,
                  child: Text(
                    'Unlock',
                    style: GoogleFonts.nunito(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            );
          },
        );
      },
    );

    controller.dispose();
    _passwordDialogShowing = false;

    if (confirmed == true && mounted) {
      _exitKiosk();
    }
  }

  void _exitKiosk() {
    _exitFullscreen();
    widget.onExit?.call();
  }

  @override
  void dispose() {
    _deactivateWakeLock();
    _exitFullscreen();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Listener(
          onPointerDown: _handlePointerDown,
          onPointerUp: _handlePointerUp,
          child: Stack(
            children: [
              // WebView (fullscreen)
              WebViewWidget(controller: _controller),

              // Loading indicator
              if (_isLoading)
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: LinearProgressIndicator(
                    backgroundColor: Colors.transparent,
                    valueColor: AlwaysStoppedAnimation<Color>(SmartMenuKioskApp.brandRed),
                    minHeight: 3,
                  ),
                ),

              // Error message
              if (_errorMessage != null && !_isLoading)
                Container(
                  color: Colors.white,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Error Loading Page',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            _errorMessage!,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () {
                            setState(() => _errorMessage = null);
                            _controller.loadRequest(Uri.parse(widget.url));
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                ),

              // Swipe-to-exit indicator
              if (_showSwipeIndicator && _swipeCount > 0)
                Positioned(
                  top: 40,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: SmartMenuKioskApp.brandBlack,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Swipe left & right to exit ($_swipeCount/$_swipesToExit)',
                        style: GoogleFonts.nunito(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
