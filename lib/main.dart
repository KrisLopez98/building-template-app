
import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/screens/main_screen.dart';
import 'package:provider/provider.dart';
import 'package:page_transition/page_transition.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // --- Font Definition ---
    final TextTheme appTextTheme = TextTheme(
      displayLarge: GoogleFonts.inter(fontSize: 57, fontWeight: FontWeight.bold),
      titleLarge: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w500),
      bodyMedium: GoogleFonts.roboto(fontSize: 14),
    ).apply(
      bodyColor: Colors.black, // Default text color for light theme
      displayColor: Colors.black,
    );

    final TextTheme darkAppTextTheme = TextTheme(
      displayLarge: GoogleFonts.inter(fontSize: 57, fontWeight: FontWeight.bold),
      titleLarge: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w500),
      bodyMedium: GoogleFonts.roboto(fontSize: 14),
    ).apply(
      bodyColor: Colors.white, // Default text color for dark theme
      displayColor: Colors.white,
    );

    // --- Light Theme Definition (Based on Image) ---
    final ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: Colors.grey[100], // Light grey background
      colorScheme: ColorScheme.fromSwatch(
        primarySwatch: Colors.grey,
        brightness: Brightness.light,
      ).copyWith(
        primary: Colors.black, // Black for primary actions
        onPrimary: Colors.white, // White text on black elements
        surface: Colors.white, // White for cards and surfaces
        onSurface: Colors.black, // Black text on white surfaces
        surfaceContainerHighest: Colors.grey[200],
      ),
      textTheme: appTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white, // White AppBar background
        foregroundColor: Colors.black, // Black title and icons
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        titleTextStyle: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
      ),
      tabBarTheme: TabBarThemeData(
        indicatorSize: TabBarIndicatorSize.tab, // Make indicator fill the tab
        labelColor: Colors.white, 
        unselectedLabelColor: Colors.black,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          color: Colors.black,
        ),
      ),
      // Correct fix for the BottomNavigationBar overflow
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedLabelStyle: TextStyle(fontSize: 12.0),
        unselectedLabelStyle: TextStyle(fontSize: 12.0),
      ),
    );

    // --- Dark Theme Definition (Consistent Inversion) ---
    final ThemeData darkTheme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: Colors.black, // Pure black background
      colorScheme: ColorScheme.fromSwatch(
        primarySwatch: Colors.grey,
        brightness: Brightness.dark,
      ).copyWith(
        primary: Colors.white, 
        onPrimary: Colors.black,
        surface: Colors.grey[900], 
        onSurface: Colors.white, 
        surfaceContainerHighest: const Color(0xFF1F1F1F),
      ),
      textTheme: darkAppTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF121212), 
        foregroundColor: Colors.white, 
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
      ),
      tabBarTheme: TabBarThemeData( 
        indicatorSize: TabBarIndicatorSize.tab, // Make indicator fill the tab
        labelColor: Colors.black, 
        unselectedLabelColor: Colors.white, 
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          color: Colors.white, 
        ),
      ),
      // Correct fix for the BottomNavigationBar overflow
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedLabelStyle: TextStyle(fontSize: 12.0),
        unselectedLabelStyle: TextStyle(fontSize: 12.0),
      ),
    );

    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Condo App',
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeProvider.themeMode,
          debugShowCheckedModeBanner: false, // Hiding the debug banner
          home: AnimatedSplashScreen.withScreenFunction(
            splash: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.home_work_outlined,
                  size: 100,
                  color: themeProvider.themeMode == ThemeMode.light ? Colors.black : Colors.white,
                ),
                const SizedBox(height: 20),
                Text(
                  'Powered by BX',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: themeProvider.themeMode == ThemeMode.light ? Colors.grey[700] : Colors.grey[400],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '© 2024 All rights reserved.',
                  style: GoogleFonts.roboto(
                    fontSize: 12,
                    color: themeProvider.themeMode == ThemeMode.light ? Colors.grey[600] : Colors.grey[500],
                  ),
                ),
              ],
            ),
            screenFunction: () async {
              await Future.delayed(const Duration(milliseconds: 500));
              return const MainScreen();
            },
            splashTransition: SplashTransition.fadeTransition,
            pageTransitionType: PageTransitionType.fade,
            backgroundColor: themeProvider.themeMode == ThemeMode.light ? Colors.grey[100]! : Colors.black,
            duration: 1500,
          ),
        );
      },
    );
  }
}
