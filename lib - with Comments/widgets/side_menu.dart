import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../settings/color_theme.dart'; // Imports color constants for themes.
import '../settings/json_localizations.dart'; // Manages app localization.
import '../settings/theme_notifier.dart'; // Manages the app's theme state.
import '../settings/app_themes.dart'; // Provides theme definitions.

// A function that builds and displays a custom side menu using a general dialog.
void openSideMenu(BuildContext context) {
  showGeneralDialog(
    context: context,
    barrierLabel: "Side Menu", // Accessibility label for the overlay.
    barrierDismissible: true, // The menu can be dismissed by tapping outside of it.
    barrierColor: Colors.black54, // A semi-transparent black background overlay.
    transitionDuration: const Duration(milliseconds: 300), // Animation speed.
    pageBuilder: (_, __, ___) {
      // The pageBuilder builds the main content of the dialog.
      return Align(
        alignment: Alignment.centerRight, // Position the menu on the right side.
        child: Material(
          // Material widget is needed for proper theme rendering of child widgets.
          color: Colors.transparent,
          child: Consumer<ThemeNotifier>(
            // Use a Consumer to rebuild the menu when the theme changes.
            builder: (context, themeNotifier, _) {
              final currentTheme = themeNotifier.currentTheme;
              final t = context.watch<JsonLocalizations>(); // For translated text.

              // Determine menu colors dynamically based on the current theme.
              late Color backgroundColor;
              late Color textColor;
              late Color iconColor;

              if (currentTheme == AppTheme.dark) {
                backgroundColor = DarkThemeColors.cardBackground;
                textColor = DarkThemeColors.primaryText;
                iconColor = DarkThemeColors.activeIcon;
              } else if (currentTheme == AppTheme.light) {
                backgroundColor = LightThemeColors.cardBackground;
                textColor = LightThemeColors.primaryText;
                iconColor = LightThemeColors.activeIcon;
              } else {
                // For the default theme, use the first bot's color scheme as a base.
                final botColors = AppThemes.botColors(0);
                backgroundColor = botColors.cardBackground;
                textColor = DefaultThemeColors.primaryText;
                iconColor = DefaultThemeColors.defaultIcon;
              }

              // The main container for the side menu's UI.
              return Container(
                width: MediaQuery.of(context).size.width * 0.30, // 30% of screen width.
                height: MediaQuery.of(context).size.height, // Full screen height.
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(24), // Rounded corners on the left side.
                  ),
                ),
                child: SafeArea(
                  // Ensures content is not obscured by system UI (like notches).
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Menu Title
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            t.t('main_menu'), // Translated title.
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              fontStyle: FontStyle.italic,
                              color: textColor,
                            ),
                          ),
                        ),
                        Divider(color: textColor.withOpacity(0.5)),

                        // Theme selection dropdown section.
                        ExpansionTile(
                          leading: Icon(Icons.palette, color: iconColor),
                          title: Text(t.t('theme'), style: TextStyle(color: textColor)),
                          children: [
                            ListTile(
                              title: const Text('🌸 Default'),
                              onTap: () => themeNotifier.setTheme(AppTheme.defaultTheme),
                            ),
                            ListTile(
                              title: const Text('☀️ Light'),
                              onTap: () => themeNotifier.setTheme(AppTheme.light),
                            ),
                            ListTile(
                              title: const Text('🌙 Dark'),
                              onTap: () => themeNotifier.setTheme(AppTheme.dark),
                            ),
                          ],
                        ),

                        // Language selection dropdown section.
                        ExpansionTile(
                          leading: Icon(Icons.language, color: iconColor),
                          title: Text(t.t('language'), style: TextStyle(color: textColor)),
                          children: [
                            ListTile(
                              title: const Text('English'),
                              onTap: () {
                                // Use context.read inside a callback for state changes.
                                context.read<JsonLocalizations>().setLanguage('en');
                                Navigator.pop(context); // Close the menu after selection.
                              },
                            ),
                            ListTile(
                              title: const Text('Tagalog'),
                              onTap: () {
                                context.read<JsonLocalizations>().setLanguage('tl');
                                Navigator.pop(context);
                              },
                            ),
                            ListTile(
                              title: const Text('Spanish'),
                              onTap: () {
                                context.read<JsonLocalizations>().setLanguage('es');
                                Navigator.pop(context);
                              },
                            ),
                            ListTile(
                              title: const Text('Japanese'),
                              onTap: () {
                                context.read<JsonLocalizations>().setLanguage('ja');
                                Navigator.pop(context);
                              },
                            ),
                            ListTile(
                              title: const Text('Korean'),
                              onTap: () {
                                context.read<JsonLocalizations>().setLanguage('ko');
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),

                        // Placeholder for "Add Bot" functionality.
                        ListTile(
                          leading: Icon(Icons.person_add, color: iconColor),
                          title: Text(t.t('add_bot'), style: TextStyle(color: textColor)),
                          onTap: () {
                            // This feature is not yet implemented.
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );
    },
    // The transitionBuilder defines how the dialog animates into view.
    transitionBuilder: (_, animation, __, child) {
      // Animate the offset from off-screen right (1, 0) to on-screen (0, 0).
      final tween = Tween<Offset>(
        begin: const Offset(1, 0),
        end: Offset.zero,
      );
      // Use SlideTransition to apply the animation.
      return SlideTransition(
        position: animation.drive(tween),
        child: child,
      );
    },
  );
}
