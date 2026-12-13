import 'package:material_ui/material_ui.dart';

const tomato = Color(0xFFD9481C);
const cream = Color(0xFFFFF8F0);
const ink = Color(0xFF2B1D16);

ThemeData kitchenTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: tomato,
    surface: cream,
    primary: tomato,
  );
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: cream,
    useMaterial3: true,
    textTheme: Typography.blackMountainView.apply(
      bodyColor: ink,
      displayColor: ink,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: Colors.white,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: ink.withValues(alpha: 0.08)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: ink.withValues(alpha: 0.15)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: ink.withValues(alpha: 0.15)),
      ),
    ),
  );
}

/// A soft color for a recipe's cover, the same for the same recipe.
Color coverColor(String id) {
  final hue = (id.codeUnits.fold(7, (h, c) => (h * 31 + c) & 0xffff)) % 360;
  return HSLColor.fromAHSL(1, hue.toDouble(), 0.65, 0.9).toColor();
}

/// `1 h 15 min`, `25 min`.
String duration(int minutes) {
  if (minutes < 60) return '$minutes min';
  final h = minutes ~/ 60, m = minutes % 60;
  return m == 0 ? '$h h' : '$h h $m min';
}

/// `just now`, `5 min ago`, `3 h ago`, `2 d ago`.
String ago(DateTime at) {
  final d = DateTime.now().difference(at);
  if (d.inSeconds < 45) return 'just now';
  if (d.inMinutes < 60) return '${d.inMinutes} min ago';
  if (d.inHours < 24) return '${d.inHours} h ago';
  return '${d.inDays} d ago';
}
