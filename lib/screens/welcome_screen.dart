import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';
import '../providers/app_state_provider.dart';
import '../widgets/device_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartMenu Kiosk'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              // Logo with app name
              Column(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Sun rays (yellow)
                        ...List.generate(8, (i) {
                          final angle = (i * 45) * 3.14159 / 180;
                          return Positioned(
                            top: 10 + (30 * (1 - cos(angle.toDouble()))),
                            left: 60 + (30 * sin(angle.toDouble())),
                            child: Container(
                              width: 8,
                              height: 20,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFC107),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          );
                        }),
                        // Sun arc (yellow)
                        Positioned(
                          top: 15,
                          child: Container(
                            width: 70,
                            height: 50,
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(
                                  color: const Color(0xFFFFC107),
                                  width: 8,
                                ),
                              ),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(35),
                                topRight: Radius.circular(35),
                              ),
                            ),
                          ),
                        ),
                        // S and M text (red)
                        Text(
                          'SM',
                          style: GoogleFonts.roboto(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFFDC143C),
                          ),
                        ),
                        // Dome (red)
                        Positioned(
                          bottom: 20,
                          child: Container(
                            width: 24,
                            height: 20,
                            decoration: BoxDecoration(
                              color: const Color(0xFFDC143C),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12),
                              ),
                            ),
                          ),
                        ),
                        // Dome shine
                        Positioned(
                          bottom: 22,
                          left: 8,
                          child: Container(
                            width: 6,
                            height: 10,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'SmartMenu Kiosk',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFDC143C),
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Growing Restaurants. Together.',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: Colors.grey[600],
                          fontSize: 11,
                          letterSpacing: 0.5,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Description
              Text(
                'Transform your device into a smart kiosk experience. Set up once, use everywhere.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 56),
              // Device selection question
              Text(
                'What device are you using?',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 32),
              // Device buttons
              DeviceButton(
                icon: Icons.android,
                label: 'Android',
                isSelected: appState.selectedDevice == DeviceType.android,
                onPressed: () async {
                  await appState.setDeviceType(DeviceType.android);
                  if (context.mounted) {
                    _proceedToNextStep(context, appState);
                  }
                },
              ),
              const SizedBox(height: 16),
              DeviceButton(
                icon: Icons.phone_iphone,
                label: 'iOS',
                isSelected: appState.selectedDevice == DeviceType.ios,
                onPressed: () async {
                  await appState.setDeviceType(DeviceType.ios);
                  if (context.mounted) {
                    _proceedToNextStep(context, appState);
                  }
                },
              ),
              const SizedBox(height: 16),
              DeviceButton(
                icon: Icons.computer,
                label: 'Windows',
                isSelected: appState.selectedDevice == DeviceType.windows,
                onPressed: () async {
                  await appState.setDeviceType(DeviceType.windows);
                  if (context.mounted) {
                    _proceedToNextStep(context, appState);
                  }
                },
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  void _proceedToNextStep(BuildContext context, AppStateProvider appState) {
    // The router will automatically navigate based on app state
  }
}
