import 'package:flutter/material.dart';

class Responsive {
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 600;
  }

  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width >= 600 &&
        MediaQuery.of(context).size.width < 1200;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= 1200;
  }

  static TextTheme textTheme = const TextTheme(
    headlineLarge: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Colors.blueAccent,
    ),
  );

  // static TextTheme textTheme(ColorScheme colorScheme) {
  //   return TextTheme(
  //     headlineLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: colorScheme.primary),
  //   );
  // }
}
