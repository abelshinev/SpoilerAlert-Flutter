import 'package:flutter/material.dart';

import 'auth/email_screen.dart';
import 'auth/phone_screen.dart';
import 'auth/login_screen.dart';

class AuthScreen extends StatelessWidget {
  final VoidCallback onLoginSuccess;

  const AuthScreen({super.key, required this.onLoginSuccess});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Spacer(),

            const Text(
              "SPOILER ALERT!",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
            ),

            const SizedBox(height: 40),

            // SIGN UP
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EmailScreen(onSuccess: onLoginSuccess),
                  ),
                );
              },
              child: const Text("Sign up free"),
            ),

            const SizedBox(height: 10),

            // PHONE
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[300],
                foregroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PhoneScreen(onSuccess: onLoginSuccess),
                  ),
                );
              },
              child: const Text("Continue with phone number"),
            ),

            const SizedBox(height: 20),

            // LOGIN
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LoginScreen(onSuccess: onLoginSuccess),
                  ),
                );
              },
              child: const Text(
                "Already a member? Log in",
                style: TextStyle(color: Colors.purple),
              ),
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}