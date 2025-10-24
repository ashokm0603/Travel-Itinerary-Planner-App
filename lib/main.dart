import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'app_state/app_state.dart';
import 'routes.dart';

void main() {
  runApp(const TravelGalleryApp());
}

class TravelGalleryApp extends StatelessWidget {
  const TravelGalleryApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: Consumer<AppState>(
        builder: (context, appState, _) {
          final bool isDark = appState.isDarkMode;
          final textTheme = GoogleFonts.poppinsTextTheme().apply(
            bodyColor: isDark ? Colors.white : Colors.black87,
            displayColor: isDark ? Colors.white : Colors.black87,
          );

          // ColorScheme for light/dark mode
          final colorScheme = ColorScheme.fromSeed(
            seedColor: Colors.indigo, // Primary color for light mode
            brightness: isDark ? Brightness.dark : Brightness.light,
            background: isDark ? Colors.grey[900]! : Colors.grey[50]!,
            surface: isDark ? Colors.grey[800]! : Colors.white,
            onBackground: isDark ? Colors.white70 : Colors.black87,
            onSurface: isDark ? Colors.white70 : Colors.black87,
            secondary: isDark ? Colors.tealAccent : Colors.indigoAccent,
            onPrimary: Colors.white,
          );

          final baseTheme = ThemeData(
            useMaterial3: true,
            brightness: isDark ? Brightness.dark : Brightness.light,
            colorScheme: colorScheme,
            scaffoldBackgroundColor: colorScheme.background,
            cardColor: colorScheme.surface,
            textTheme: textTheme,

            appBarTheme: AppBarTheme(
              backgroundColor: isDark ? Colors.grey[850] : Colors.indigo,
              foregroundColor: Colors.white,
              elevation: 2,
              iconTheme: const IconThemeData(color: Colors.white),
              titleTextStyle: textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            iconTheme: IconThemeData(color: colorScheme.onBackground),
            floatingActionButtonTheme: FloatingActionButtonThemeData(
              backgroundColor: colorScheme.primary,
              foregroundColor: colorScheme.onPrimary,
            ),
            listTileTheme: ListTileThemeData(
              tileColor: colorScheme.surface,
              iconColor: colorScheme.primary,
              textColor: colorScheme.onSurface,
              selectedColor: colorScheme.secondary,
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: colorScheme.primary,
                foregroundColor: colorScheme.onPrimary,
                textStyle: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            outlinedButtonTheme: OutlinedButtonThemeData(
              style: OutlinedButton.styleFrom(
                foregroundColor: colorScheme.primary,
                side: BorderSide(color: colorScheme.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            switchTheme: SwitchThemeData(
              thumbColor: MaterialStateProperty.all(colorScheme.primary),
              trackColor: MaterialStateProperty.all(
                  colorScheme.primary.withOpacity(0.5)),
            ),
            dividerColor: isDark ? Colors.white24 : Colors.black12,

            // ✅ Add TextField Theme
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: isDark ? Colors.grey[800] : Colors.grey[200],
              hintStyle: TextStyle(
                color: isDark ? Colors.white70 : Colors.black45,
              ),
              labelStyle: TextStyle(
                color: isDark ? Colors.white70 : Colors.black87,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: isDark ? Colors.white24 : Colors.black26,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: isDark ? Colors.white24 : Colors.black26,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: colorScheme.primary,
                  width: 2,
                ),
              ),
            ),
          );

          return AnimatedTheme(
            data: baseTheme,
            duration: const Duration(milliseconds: 400),
            child: MaterialApp(
              title: 'Travel Gallery',
              debugShowCheckedModeBanner: false,
              themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
              theme: baseTheme.copyWith(brightness: Brightness.light),
              darkTheme: baseTheme.copyWith(brightness: Brightness.dark),
              initialRoute: Routes.splash,
              onGenerateRoute: Routes.generateRoute,
            ),
          );
        },
      ),
    );
  }
}
