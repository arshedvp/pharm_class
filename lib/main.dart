import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const PharmClassApp());
}

class PharmClassApp extends StatelessWidget {
  const PharmClassApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'PharmClass',

      theme: ThemeData(

        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(

          seedColor: const Color(0xFF2563EB),

          brightness: Brightness.light,
        ),

        scaffoldBackgroundColor:
            const Color(0xFFF3F6FB),

        fontFamily: 'Roboto',

        appBarTheme: const AppBarTheme(

          backgroundColor: Colors.transparent,

          foregroundColor: Colors.black,

          elevation: 0,

          centerTitle: true,

          titleTextStyle: TextStyle(

            fontSize: 22,

            fontWeight: FontWeight.bold,

            color: Colors.black,
          ),
        ),

        cardTheme: CardThemeData(

          elevation: 4,

          color: Colors.white,

          shadowColor: Colors.black12,

          shape: RoundedRectangleBorder(

            borderRadius:
                BorderRadius.circular(24),
          ),
        ),
      ),

      home: const HomeScreen(),
    );
  }
}