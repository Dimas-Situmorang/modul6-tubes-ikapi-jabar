import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const seed = Color(0xff27664d);
  static ThemeData _make(Brightness brightness) => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: brightness),
    cardTheme: const CardThemeData(margin: EdgeInsets.symmetric(vertical: 5)),
    appBarTheme: const AppBarTheme(centerTitle: false),
  );
  static ThemeData get light => _make(Brightness.light);
  static ThemeData get dark => _make(Brightness.dark);
}
