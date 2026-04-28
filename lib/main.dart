import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/home_screen.dart';

/// Brand palette — coursework MyBlog identity.
const Color kBrandPurple = Color(0xFF633BB1);
const Color kBrandGold = Color(0xFFFEDD03);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyBlogApp());
}

class MyBlogApp extends StatelessWidget {
  const MyBlogApp({super.key});

  static TextTheme _luckiestTextTheme(TextTheme base, ColorScheme colors) {
    return GoogleFonts.luckiestGuyTextTheme(base).apply(
      bodyColor: colors.onSurface,
      displayColor: colors.onSurface,
    );
  }

  ThemeData _buildLightTheme() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: kBrandPurple,
      brightness: Brightness.light,
    ).copyWith(
      primary: kBrandPurple,
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFE8DEF8),
      onPrimaryContainer: const Color(0xFF21005D),
      secondary: kBrandGold,
      onSecondary: const Color(0xFF1C1500),
      secondaryContainer: const Color(0xFFFFF2A8),
      onSecondaryContainer: const Color(0xFF261A00),
      tertiary: const Color(0xFF9C7AFF),
      onTertiary: Colors.white,
      surface: const Color(0xFFFFFBFF),
      surfaceContainerLowest: Colors.white,
      surfaceContainerLow: const Color(0xFFF7F2FA),
      surfaceContainer: const Color(0xFFF3EDF7),
      surfaceContainerHigh: const Color(0xFFEDE7F1),
      surfaceContainerHighest: const Color(0xFFE7E1EB),
      onSurface: const Color(0xFF1C1B1F),
      onSurfaceVariant: const Color(0xFF49454F),
      outline: const Color(0xFF7A757F),
      outlineVariant: const Color(0xFFCAC4D0),
      surfaceTint: kBrandPurple,
    );

    final textTheme = _luckiestTextTheme(
      ThemeData(brightness: Brightness.light).textTheme,
      colorScheme,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surfaceContainerLow,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 2,
        backgroundColor: kBrandPurple,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.luckiestGuy(
          fontSize: 24,
          color: Colors.white,
          letterSpacing: 0.5,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actionsIconTheme: const IconThemeData(color: Colors.white),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shadowColor: kBrandPurple.withValues(alpha: 0.18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        clipBehavior: Clip.antiAlias,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: kBrandPurple,
          foregroundColor: Colors.white,
          textStyle: GoogleFonts.luckiestGuy(fontSize: 16),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: kBrandPurple,
          side: const BorderSide(color: kBrandPurple, width: 2),
          textStyle: GoogleFonts.luckiestGuy(fontSize: 15),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: kBrandPurple, width: 2),
        ),
        labelStyle: GoogleFonts.luckiestGuy(
          fontSize: 14,
          color: colorScheme.onSurfaceVariant,
        ),
        floatingLabelStyle: GoogleFonts.luckiestGuy(
          fontSize: 14,
          color: kBrandPurple,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: kBrandGold,
        foregroundColor: const Color(0xFF1C1500),
        extendedTextStyle: GoogleFonts.luckiestGuy(
          fontSize: 16,
          color: const Color(0xFF1C1500),
        ),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      searchBarTheme: SearchBarThemeData(
        backgroundColor: WidgetStatePropertyAll(colorScheme.surface),
        elevation: const WidgetStatePropertyAll(2),
        side: WidgetStatePropertyAll(
          BorderSide(color: colorScheme.outlineVariant),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        hintStyle: WidgetStatePropertyAll(
          GoogleFonts.luckiestGuy(
            fontSize: 15,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        textStyle: WidgetStatePropertyAll(
          GoogleFonts.luckiestGuy(
            fontSize: 15,
            color: colorScheme.onSurface,
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        titleTextStyle: GoogleFonts.luckiestGuy(
          fontSize: 22,
          color: colorScheme.onSurface,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF4A2C8A),
        contentTextStyle: GoogleFonts.luckiestGuy(
          color: Colors.white,
          fontSize: 15,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  ThemeData _buildDarkTheme() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: kBrandPurple,
      brightness: Brightness.dark,
    ).copyWith(
      primary: const Color(0xFFD0BCFF),
      onPrimary: const Color(0xFF381E72),
      primaryContainer: const Color(0xFF4F378B),
      onPrimaryContainer: const Color(0xFFEADDFF),
      secondary: kBrandGold,
      onSecondary: const Color(0xFF1C1500),
      secondaryContainer: const Color(0xFF5C4A00),
      onSecondaryContainer: const Color(0xFFFFF2A8),
      surface: const Color(0xFF1C1B1F),
      surfaceContainerLowest: const Color(0xFF0F0E11),
      surfaceContainerLow: const Color(0xFF252329),
      surfaceContainer: const Color(0xFF2B2930),
      surfaceContainerHigh: const Color(0xFF36343B),
      surfaceContainerHighest: const Color(0xFF413F47),
      onSurface: const Color(0xFFE6E1E5),
      onSurfaceVariant: const Color(0xFFCAC4D0),
      outline: const Color(0xFF948F99),
      outlineVariant: const Color(0xFF49454F),
      surfaceTint: kBrandPurple,
    );

    final textTheme = _luckiestTextTheme(
      ThemeData(brightness: Brightness.dark).textTheme,
      colorScheme,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surfaceContainerLow,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 2,
        backgroundColor: const Color(0xFF2D1B55),
        foregroundColor: kBrandGold,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.luckiestGuy(
          fontSize: 24,
          color: kBrandGold,
          letterSpacing: 0.5,
        ),
        iconTheme: const IconThemeData(color: kBrandGold),
        actionsIconTheme: const IconThemeData(color: kBrandGold),
      ),
      cardTheme: CardThemeData(
        elevation: 3,
        shadowColor: Colors.black54,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        clipBehavior: Clip.antiAlias,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primaryContainer,
          foregroundColor: colorScheme.onPrimaryContainer,
          textStyle: GoogleFonts.luckiestGuy(fontSize: 16),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: kBrandGold,
          side: const BorderSide(color: kBrandGold, width: 2),
          textStyle: GoogleFonts.luckiestGuy(fontSize: 15),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: kBrandGold, width: 2),
        ),
        labelStyle: GoogleFonts.luckiestGuy(
          fontSize: 14,
          color: colorScheme.onSurfaceVariant,
        ),
        floatingLabelStyle: GoogleFonts.luckiestGuy(
          fontSize: 14,
          color: kBrandGold,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: kBrandGold,
        foregroundColor: const Color(0xFF1C1500),
        extendedTextStyle: GoogleFonts.luckiestGuy(
          fontSize: 16,
          color: const Color(0xFF1C1500),
        ),
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      searchBarTheme: SearchBarThemeData(
        backgroundColor: WidgetStatePropertyAll(colorScheme.surfaceContainerHigh),
        elevation: const WidgetStatePropertyAll(2),
        side: WidgetStatePropertyAll(
          BorderSide(color: colorScheme.outline),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        hintStyle: WidgetStatePropertyAll(
          GoogleFonts.luckiestGuy(
            fontSize: 15,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        textStyle: WidgetStatePropertyAll(
          GoogleFonts.luckiestGuy(
            fontSize: 15,
            color: colorScheme.onSurface,
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        titleTextStyle: GoogleFonts.luckiestGuy(
          fontSize: 22,
          color: colorScheme.onSurface,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF3D2566),
        contentTextStyle: GoogleFonts.luckiestGuy(
          color: kBrandGold,
          fontSize: 15,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyBlog',
      debugShowCheckedModeBanner: false,
      theme: _buildLightTheme(),
      darkTheme: _buildDarkTheme(),
      themeMode: ThemeMode.system,
      home: const HomeScreen(),
    );
  }
}
