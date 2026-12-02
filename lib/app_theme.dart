import 'package:material_ui/material_ui.dart';

const navy = Color(0xFF1B3A6B);
const blue = Color(0xFF2563EB);
const bg = Color(0xFFF8FAFC);
const ink = Color(0xFF1E293B);
const muted = Color(0xFF64748B);
const subtle = Color(0xFF94A3B8);
const border = Color(0xFFE2E8F0);
const paleBlue = Color(0xFFEFF6FF);
const green = Color(0xFF22C55E);
const purple = Color(0xFF6366F1);
const amber = Color(0xFFF59E0B);
const red = Color(0xFFDC2626);
const paleRed = Color(0xFFFEF2F2);
const sky = Color(0xFF0EA5E9);
const gradient = LinearGradient(colors: [navy, blue], begin: Alignment.topLeft, end: Alignment.bottomRight);

final appTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: navy, primary: navy),
  scaffoldBackgroundColor: bg,
  appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: ink, elevation: 0, surfaceTintColor: Colors.transparent),
  textTheme: const TextTheme(bodyMedium: TextStyle(color: ink)),
  inputDecorationTheme: InputDecorationTheme(
    filled: true, fillColor: Colors.white, isDense: true,
    contentPadding: const EdgeInsets.all(14),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: border)),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: border)),
  ),
);
