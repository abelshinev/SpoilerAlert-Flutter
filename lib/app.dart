
import 'package:flutter/material.dart';
import 'screens/main_screen.dart';
import 'screens/auth_screen.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isLoggedIn = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: isLoggedIn
          ? const MainScreen()
          : AuthScreen(
        onLoginSuccess: () {
          setState(() {
            isLoggedIn = true;
          });
        },
      ),
    );
  }
}