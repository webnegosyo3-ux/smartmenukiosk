import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/app_state_provider.dart';
import '../utils/url_validator.dart';

class KioskUrlScreen extends StatefulWidget {
  const KioskUrlScreen({Key? key}) : super(key: key);

  @override
  State<KioskUrlScreen> createState() => _KioskUrlScreenState();
}

class _KioskUrlScreenState extends State<KioskUrlScreen> {
  late TextEditingController _urlController;
  String? _errorMessage;
  bool _isLoading = false;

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

  void _validateAndSave() {
    setState(() {
      _errorMessage = null;
    });

    final url = _urlController.text.trim();
    final validation = UrlValidator.validate(url);

    if (!validation['isValid']) {
      setState(() {
        _errorMessage = validation['message'];
      });
      return;
    }

    // Save URL and proceed
    final appState = Provider.of<AppStateProvider>(context, listen: false);
    appState.setKioskUrl(url);
  }

  Future<void> _testLink() async {
    final url = _urlController.text.trim();
    final validation = UrlValidator.validate(url);

    if (!validation['isValid']) {
      setState(() {
        _errorMessage = validation['message'];
      });
      return;
    }

    setState(() => _isLoading = true);

    try {
      final Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Cannot open link')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartMenu Kiosk'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Header
              Text(
                'Enter Kiosk URL',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Enter the website link that will be displayed in kiosk mode.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              const SizedBox(height: 32),
              // URL Input Field
              TextField(
                controller: _urlController,
                keyboardType: TextInputType.url,
                decoration: InputDecoration(
                  hintText: 'https://example.com',
                  labelText: 'Kiosk URL',
                  prefixIcon: const Icon(Icons.link),
                  errorText: _errorMessage,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: _errorMessage != null ? Colors.red : Colors.grey[300]!,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFFDC143C),
                      width: 2,
                    ),
                  ),
                ),
                onChanged: (value) {
                  if (_errorMessage != null) {
                    setState(() => _errorMessage = null);
                  }
                },
              ),
              const SizedBox(height: 24),
              // Test Link Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _isLoading ? null : _testLink,
                  icon: const Icon(Icons.preview),
                  label: Text(_isLoading ? 'Loading...' : 'Test Link'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: const BorderSide(color: Color(0xFFDC143C)),
                  ),
                ),
              ),
              const SizedBox(height: 48),
              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _validateAndSave,
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Continue to Kiosk Mode'),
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
  }
}
