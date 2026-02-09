import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'services/firebase_options.dart'; // Contains Firebase project configuration.
import 'screens/choice_screen.dart'; // The first screen shown to the user.
import 'settings/theme_notifier.dart'; // Manages the application's theme (e.g., light/dark mode).
import 'settings/json_localizations.dart'; // Manages app localization and language switching.

// The main entry point of the application.
void main() async {
  // Ensure that Flutter's widget binding is initialized. This is required before
  // running any asynchronous operations or using plugins before runApp().
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase using the platform-specific options.
  // The 'await' keyword pauses execution until Firebase is connected.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Create an instance of the localization service.
  final jsonLocale = JsonLocalizations();
  // Load the localization JSON file for the default or saved language.
  await jsonLocale.loadJson();

  // Run the Flutter application.
  runApp(
    // MultiProvider makes multiple objects available to the entire widget tree beneath it.
    // This is used for state management throughout the app.
    MultiProvider(
      providers: [
        // Provides the ThemeNotifier instance to manage and listen for theme changes.
        ChangeNotifierProvider(create: (_) => ThemeNotifier()),
        // Provides the JsonLocalizations instance to manage and listen for language changes.
        ChangeNotifierProvider(create: (_) => jsonLocale),
      ],
      // The root widget of the application.
      child: const ChatApp(),
    ),
  );
}

// ChatApp is the root widget of the application.
class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch for changes in ThemeNotifier. When the theme changes, this widget will rebuild.
    final themeNotifier = context.watch<ThemeNotifier>();
    // Watch for changes in JsonLocalizations. When the language changes, this widget will rebuild.
    final localeProvider = context.watch<JsonLocalizations>();

    // MaterialApp is the core component that provides routing, theming, and other standard app functionality.
    return MaterialApp(
      title: '🌸SMART MOCHI🌸',
      debugShowCheckedModeBanner: false, // Hides the "debug" banner in the top-right corner.
      // Set the app's theme using the data from ThemeNotifier.
      theme: themeNotifier.themeData,
      // The <caret> was here. This is where you might add more MaterialApp properties.
      // For example:
      // supportedLocales: [ ... ],
      // localizationsDelegates: [ ... ],

      // Set the application's current language/locale from the provider.
      locale: Locale(localeProvider.currentLangCode),

      // The default screen to display when the app starts.
      home: const ChoiceScreen(),
    );
  }
}
