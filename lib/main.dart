import 'package:flutter/material.dart';
import 'package:whatsapp/screens/splash_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF25D366),
          foregroundColor: Colors.white,
        )
      ),
      home: SplashScreen(),
    );
  }
}
