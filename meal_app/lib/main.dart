import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:meal_app/screens/tabs.dart';


final theme = ThemeData(
  useSystemColors: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color.fromARGB(255, 250, 138, 34),
    surface: Colors.black,
    onSurface: Colors.white,
    ),
  textTheme: GoogleFonts.latoTextTheme(),
);

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
      ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: theme,
      home : const TabsScreen(),
    );
  }
}