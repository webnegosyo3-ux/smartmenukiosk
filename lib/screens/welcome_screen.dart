import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../main.dart';
import '../providers/app_state_provider.dart';
import '../utils/url_validator.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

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
      appBar: AppBar(
        title: const Text('SmartMenu Kiosk'),
        elevation: 0,
      ),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 32),
              // Logo
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.10),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  'assets/icons/smart_menu_logo.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 24),
              // App name with brand colors
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Smart',
                      style: GoogleFonts.poppins(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: SmartMenuKioskApp.brandBlack,
                      ),
                    ),
                    TextSpan(
                      text: ' Menu',
                      style: GoogleFonts.poppins(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: SmartMenuKioskApp.brandRed,
                      ),
                    ),
                    TextSpan(
                      text: ' Kiosk',
                      style: GoogleFonts.poppins(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: SmartMenuKioskApp.brandBlack,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'I-set ang website link at i-activate ang kiosk mode.',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // URL Input
              TextField(
                controller: _urlController,
                keyboardType: TextInputType.url,
                style: GoogleFonts.poppins(fontSize: 15),
                decoration: InputDecoration(
                  hintText: 'https://example.com',
                  labelText: 'Website Link',
                  labelStyle: GoogleFonts.poppins(color: Colors.grey[600]),
                  prefixIcon: const Icon(Icons.link, color: SmartMenuKioskApp.brandRed),
                  errorText: _errorMessage,
                  errorStyle: GoogleFonts.poppins(fontSize: 12),
                ),
                onChanged: (value) {
                  if (_errorMessage != null) {
                    setState(() => _errorMessage = null);
                  }
                },
              ),
              const Spacer(),
              // Allow Kiosk Mode Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _startKioskMode,
                  icon: const Icon(Icons.fullscreen, size: 22),
                  label: Text(
                    'Allow Kiosk Mode',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // Hint
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.swipe_left, size: 18, color: SmartMenuKioskApp.brandYellow),
                  const SizedBox(width: 6),
                  Text(
                    'Swipe left ng 5 beses para lumabas',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
