import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'providers/app_state_provider.dart';
import 'screens/welcome_screen.dart';
import 'screens/kiosk_url_screen.dart';
import 'screens/kiosk_mode_screen.dart';
import 'screens/walkthrough_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SmartMenuKioskApp());
}

class SmartMenuKioskApp extends StatelessWidget {
  const SmartMenuKioskApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppStateProvider()),
      ],
      child: MaterialApp(
        title: 'SmartMenu Kiosk',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFDC143C), // SmartMenu Red
            brightness: Brightness.light,
          ),
          textTheme: GoogleFonts.robotoTextTheme(),
          appBarTheme: AppBarTheme(
            centerTitle: true,
            backgroundColor: const Color(0xFFDC143C), // SmartMenu Red
            foregroundColor: Colors.white,
            elevation: 0,
            titleTextStyle: GoogleFonts.roboto(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFDC143C),
            brightness: Brightness.dark,
          ),
          textTheme: GoogleFonts.robotoTextTheme(ThemeData.dark().textTheme),
        ),
        themeMode: ThemeMode.light,
        home: const AppRouter(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}

class AppRouter extends StatelessWidget {
  const AppRouter({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AppStateProvider>(
      builder: (context, appState, _) {
        // Show walkthrough on first launch
        if (!appState.walkthroughCompleted && appState.kioskUrl.isNotEmpty) {
          return const WalkthroughScreen();
        }

        // Navigate based on current step
        switch (appState.currentStep) {
          case AppStep.welcome:
            return const WelcomeScreen();
          case AppStep.kioskUrl:
            return const KioskUrlScreen();
          case AppStep.kioskMode:
            return const KioskModeScreen();
          case AppStep.kiosk:
            return const KioskModeScreen();
        }
      },
    );
  }
}
