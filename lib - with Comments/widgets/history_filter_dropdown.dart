import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../settings/theme_notifier.dart'; // Manages the app's theme state.
import '../settings/color_theme.dart'; // Defines color constants for themes.
import '../settings/app_themes.dart'; // Defines the ThemeData for themes.

// A custom, theme-aware dropdown widget for filtering the chat history.
class HistoryFilterDropdown extends StatelessWidget {
  // The list of filter options to display in the dropdown menu.
  final List<String> filters;
  // The currently selected filter value that is displayed.
  final String value;
  // A callback function that is triggered when a new filter is selected.
  final ValueChanged<String> onChanged;

  const HistoryFilterDropdown({
    super.key,
    required this.filters,
    required this.value,
    required this.onChanged,
  });

  // This function manually builds and displays the popup menu.
  void _showDropdown(BuildContext context, GlobalKey key) {
    // Find the render box of the widget to determine its position and size.
    final RenderBox row =
    key.currentContext!.findRenderObject() as RenderBox;
    final RenderBox overlay =
    Overlay.of(context).context.findRenderObject() as RenderBox;

    // Calculate the position of the widget on the screen.
    final Offset position =
    row.localToGlobal(Offset.zero, ancestor: overlay);

    // Get the theme notifier without listening for changes, as we only need the current state.
    final themeNotifier = Provider.of<ThemeNotifier>(context, listen: false);
    final currentTheme = themeNotifier.currentTheme;

    // Declare color variables for the popup menu.
    late Color popupBackground;
    late Color textColor;

    // Set the popup menu's colors based on the current application theme.
    if (currentTheme == AppTheme.light) {
      popupBackground = LightThemeColors.appBarBackground;
      textColor = LightThemeColors.primaryText;
    } else if (currentTheme == AppTheme.dark) {
      popupBackground = DarkThemeColors.appBarBackground;
      textColor = DarkThemeColors.primaryText;
    } else { // Default theme
      popupBackground = DefaultThemeColors.lightPink;
      textColor = DefaultThemeColors.primaryText;
    }

    // Use Flutter's built-in showMenu to display the custom-styled dropdown.
    showMenu<String>(
      context: context,
      color: popupBackground, // Set the background color of the menu.
      // Define the position of the menu relative to the dropdown button.
      position: RelativeRect.fromLTRB(
        position.dx, // Left
        position.dy + row.size.height, // Top (just below the button)
        overlay.size.width - position.dx - row.size.width, // Right
        overlay.size.height - position.dy, // Bottom
      ),
      // Create a list of menu items from the 'filters' list.
      items: filters.map((f) {
        return PopupMenuItem<String>(
          value: f,
          child: Text(f, style: TextStyle(color: textColor)), // Style text with theme color.
        );
      }).toList(),
    ).then((selected) {
      // After the user selects an item (or dismisses the menu), this code runs.
      if (selected != null) {
        // If an item was selected, call the onChanged callback with the new value.
        onChanged(selected);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Get the theme notifier to style the dropdown button itself.
    final themeNotifier = Provider.of<ThemeNotifier>(context);
    final currentTheme = themeNotifier.currentTheme;

    // Declare color variables for the dropdown button's display.
    late Color displayColor;
    late Color displayTextColor;

    // Set the display colors based on the current theme.
    if (currentTheme == AppTheme.light) {
      displayColor = LightThemeColors.appBarBackground;
      displayTextColor = LightThemeColors.primaryText;
    } else if (currentTheme == AppTheme.dark) {
      displayColor = DarkThemeColors.appBarBackground;
      displayTextColor = DarkThemeColors.primaryText;
    } else { // Default theme
      displayColor = DefaultThemeColors.lightPink;
      displayTextColor = DefaultThemeColors.primaryText;
    }

    // A GlobalKey to track the position of the dropdown button.
    final GlobalKey dropdownKey = GlobalKey();

    // The visible part of the dropdown widget.
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: displayColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: displayTextColor.withOpacity(0.5)), // Add a subtle border.
      ),
      child: Row(
        key: dropdownKey, // Assign the key to this Row.
        mainAxisSize: MainAxisSize.min, // The row should only be as wide as its children.
        children: [
          // Display the currently selected value.
          Text(value, style: TextStyle(color: displayTextColor)),
          const SizedBox(width: 4),
          // A tappable icon to trigger the dropdown menu.
          GestureDetector(
            onTap: () => _showDropdown(context, dropdownKey),
            child: Icon(Icons.keyboard_arrow_down, color: displayTextColor),
          ),
        ],
      ),
    );
  }
}
