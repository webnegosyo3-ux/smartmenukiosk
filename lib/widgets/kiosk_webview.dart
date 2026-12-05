import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import '../main.dart';

class KioskWebView extends StatefulWidget {
  final String url;
  final VoidCallback? onExit;

  const KioskWebView({
    Key? key,
    required this.url,
    this.onExit,
  }) : super(key: key);

  @override
  State<KioskWebView> createState() => _KioskWebViewState();
}

class _KioskWebViewState extends State<KioskWebView> {
  late WebViewController _controller;
  bool _isLoading = true;
  String? _errorMessage;

  // Swipe-to-exit detection
  static const int _swipesToExit = 5;
  static const double _minSwipeDistance = 50;
  static const int _swipeTimeoutMs = 2500;

  int _leftSwipeCount = 0;
  Offset? _pointerStart;
  DateTime? _lastSwipeTime;
  bool _showSwipeIndicator = false;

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

    if (dx < -_minSwipeDistance) {
      // Left swipe detected
      final now = DateTime.now();
      if (_lastSwipeTime != null &&
          now.difference(_lastSwipeTime!).inMilliseconds > _swipeTimeoutMs) {
        _leftSwipeCount = 0;
      }
      _leftSwipeCount++;
      _lastSwipeTime = now;

      setState(() => _showSwipeIndicator = true);

      if (_leftSwipeCount >= _swipesToExit) {
        _leftSwipeCount = 0;
        _exitKiosk();
      } else {
        // Hide indicator after a short delay
        Future.delayed(const Duration(milliseconds: 800), () {
          if (mounted) setState(() => _showSwipeIndicator = false);
        });
      }
    } else if (dx > _minSwipeDistance) {
      // Right swipe resets counter
      _leftSwipeCount = 0;
    }

    _pointerStart = null;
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
    return WillPopScope(
      onWillPop: () async => false,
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
              if (_showSwipeIndicator && _leftSwipeCount > 0)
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
                        'Swipe left $_swipesToExit times to exit ($_leftSwipeCount/$_swipesToExit)',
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
