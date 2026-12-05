import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'providers/app_state_provider.dart';
import 'screens/welcome_screen.dart';
import 'screens/kiosk_mode_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SmartMenuKioskApp());
}

class SmartMenuKioskApp extends StatelessWidget {
  const SmartMenuKioskApp({super.key});

  // Brand colors extracted from logo
  static const Color brandRed = Color(0xFFE31E24);
  static const Color brandYellow = Color(0xFFFFB300);
  static const Color brandBlack = Color(0xFF1A1A1A);
  static const Color brandWhite = Color(0xFFFFFFFF);
  static const Color brandBg = Color(0xFFFFF8F0); // warm off-white like logo bg

  @override
  Widget build(BuildContext context) {
    // Nunito matches the logo's rounded bold font style
    final baseTextTheme = ThemeData(brightness: Brightness.light).textTheme;

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppStateProvider()),
      ],
      child: MaterialApp(
        title: 'SmartMenu Kiosk',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.light,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: brandRed,
            primary: brandRed,
            secondary: brandYellow,
            surface: brandBg,
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: brandBg,
          textTheme: baseTextTheme.copyWith(
            displayLarge: GoogleFonts.nunito(
              fontWeight: FontWeight.w900,
              color: brandBlack,
            ),
            displayMedium: GoogleFonts.nunito(
              fontWeight: FontWeight.w900,
              color: brandBlack,
            ),
            headlineLarge: GoogleFonts.nunito(
              fontWeight: FontWeight.w800,
              color: brandBlack,
            ),
            headlineMedium: GoogleFonts.nunito(
              fontWeight: FontWeight.w800,
              color: brandBlack,
            ),
            headlineSmall: GoogleFonts.nunito(
              fontWeight: FontWeight.w700,
              color: brandBlack,
            ),
            titleLarge: GoogleFonts.nunito(
              fontWeight: FontWeight.w700,
              color: brandBlack,
            ),
            titleMedium: GoogleFonts.nunito(
              fontWeight: FontWeight.w600,
              color: brandBlack,
            ),
            bodyLarge: GoogleFonts.nunito(
              fontWeight: FontWeight.w500,
              color: brandBlack,
            ),
            bodyMedium: GoogleFonts.nunito(
              fontWeight: FontWeight.w400,
              color: brandBlack,
            ),
            labelLarge: GoogleFonts.nunito(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: brandWhite,
            ),
          ),
          appBarTheme: AppBarTheme(
            centerTitle: true,
            backgroundColor: brandRed,
            foregroundColor: brandWhite,
            elevation: 0,
            shadowColor: Colors.transparent,
            titleTextStyle: GoogleFonts.nunito(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: brandWhite,
              letterSpacing: 0.3,
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: brandRed,
              foregroundColor: brandWhite,
              elevation: 3,
              shadowColor: brandRed.withValues(alpha: 0.4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              textStyle: GoogleFonts.nunito(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.3,
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: brandWhite,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFE0D0C0), width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: brandRed, width: 2.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: brandRed, width: 1.5),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: brandRed, width: 2.5),
            ),
            labelStyle: GoogleFonts.nunito(
              color: const Color(0xFF888888),
              fontWeight: FontWeight.w600,
            ),
            hintStyle: GoogleFonts.nunito(
              color: const Color(0xFFBBBBBB),
              fontWeight: FontWeight.w500,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 18,
            ),
          ),
          cardTheme: CardThemeData(
            color: brandWhite,
            elevation: 2,
            shadowColor: Colors.black.withValues(alpha: 0.08),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        home: const AppRouter(),
      ),
    );
  }
}

class AppRouter extends StatelessWidget {
  const AppRouter({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppStateProvider>(
      builder: (context, appState, _) {
        if (appState.kioskModeActive) {
          return const KioskModeScreen();
        }
        return const WelcomeScreen();
      },
    );
  }
}
