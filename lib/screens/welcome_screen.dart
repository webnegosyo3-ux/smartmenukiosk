import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import '../providers/app_state_provider.dart';
import '../utils/url_validator.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  late TextEditingController _urlController;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    final appState = Provider.of<AppStateProvider>(context, listen: false);
    _urlController = TextEditingController(text: appState.kioskUrl);
  }

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  void _startKioskMode() {
    setState(() => _errorMessage = null);

    final url = _urlController.text.trim();
    final validation = UrlValidator.validate(url);

    if (!validation['isValid']) {
      setState(() => _errorMessage = validation['message']);
      return;
    }

    final appState = Provider.of<AppStateProvider>(context, listen: false);
    appState.setKioskUrl(url);
    appState.setKioskModeActive(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Gradient background matching logo warm tones
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFF3E0), // warm yellow-white at top
              Color(0xFFFFF8F0), // soft off-white at bottom
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 36),

                // Logo with shadow + yellow ring border like the logo
                Container(
                  width: 170,
                  height: 170,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(36),
                    border: Border.all(
                      color: SmartMenuKioskApp.brandYellow,
                      width: 3.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: SmartMenuKioskApp.brandRed.withValues(alpha: 0.18),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                      BoxShadow(
                        color: SmartMenuKioskApp.brandYellow.withValues(alpha: 0.15),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    'assets/icons/smart_menu_logo.png',
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 28),

                // App title matching logo typography exactly
                // "Smart" black, "Menu" red, "Kiosk" black — bold rounded
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Smart',
                        style: GoogleFonts.nunito(
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          color: SmartMenuKioskApp.brandBlack,
                          letterSpacing: -0.5,
                        ),
                      ),
                      TextSpan(
                        text: ' Menu',
                        style: GoogleFonts.nunito(
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          color: SmartMenuKioskApp.brandRed,
                          letterSpacing: -0.5,
                        ),
                      ),
                      TextSpan(
                        text: ' Kiosk',
                        style: GoogleFonts.nunito(
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          color: SmartMenuKioskApp.brandBlack,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 6),

                // Yellow underline accent matching logo bottom swoosh
                Container(
                  width: 80,
                  height: 4,
                  decoration: BoxDecoration(
                    color: SmartMenuKioskApp.brandYellow,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  'Enter your menu website and start kiosk mode',
                  style: GoogleFonts.nunito(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF888888),
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 36),

                // URL input card
                Container(
                  decoration: BoxDecoration(
                    color: SmartMenuKioskApp.brandWhite,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.07),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Website URL',
                        style: GoogleFonts.nunito(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: SmartMenuKioskApp.brandBlack,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _urlController,
                        keyboardType: TextInputType.url,
                        style: GoogleFonts.nunito(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: SmartMenuKioskApp.brandBlack,
                        ),
                        decoration: InputDecoration(
                          hintText: 'https://yourmenu.com',
                          prefixIcon: const Icon(
                            Icons.link_rounded,
                            color: SmartMenuKioskApp.brandRed,
                          ),
                          errorText: _errorMessage,
                        ),
                        onChanged: (value) {
                          if (_errorMessage != null) {
                            setState(() => _errorMessage = null);
                          }
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Launch button — bold, full-width, red with yellow shadow
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _startKioskMode,
                    icon: const Icon(Icons.rocket_launch_rounded, size: 22),
                    label: Text(
                      'Launch Kiosk Mode',
                      style: GoogleFonts.nunito(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.3,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      backgroundColor: SmartMenuKioskApp.brandRed,
                      foregroundColor: SmartMenuKioskApp.brandWhite,
                      elevation: 4,
                      shadowColor: SmartMenuKioskApp.brandYellow.withValues(alpha: 0.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Exit hint with yellow icon
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: SmartMenuKioskApp.brandYellow.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: SmartMenuKioskApp.brandYellow.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.swipe_rounded,
                        size: 18,
                        color: SmartMenuKioskApp.brandYellow,
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Swipe left & right 15× then enter password to exit',
                          style: GoogleFonts.nunito(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF886600),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
