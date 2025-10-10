import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'mobile/landing_page_mobile.dart';
import 'web/landing_page_web.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Melissa\'s Portfolio',
      theme: ThemeData.dark(
        useMaterial3: true,
      ).copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(255, 49, 41, 60),
        cardTheme: CardThemeData(
          color: const Color.fromARGB(255, 73, 62, 88),
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 10.0,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 49, 41, 60),
          foregroundColor: Colors.white,
          elevation: 0.0,
          titleTextStyle: TextStyle(
            color: Colors.white
          ),
        ),
        textTheme: GoogleFonts.archivoTextTheme(
          ThemeData.dark().textTheme,
        ).apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
      ),
      home: LayoutBuilder(builder: (context, constraints) {
        if (constraints.maxWidth > 800 ) {
          return const LandingPageWeb();
        } else {
          return const LandingPageMobile();
        }
      })
    );
  }
}