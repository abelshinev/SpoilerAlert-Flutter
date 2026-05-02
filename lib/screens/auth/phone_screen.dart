import 'package:flutter/material.dart';
import 'code_screen.dart';

class PhoneScreen extends StatelessWidget {
  final VoidCallback onSuccess;

  const PhoneScreen({super.key, required this.onSuccess});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create account")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Enter phone number", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            const TextField(decoration: InputDecoration(hintText: "+91 Phone Number")),

            const Spacer(),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CodeScreen(onSuccess: onSuccess),
                  ),
                );
              },
              child: const Text("Next"),
            )
          ],
        ),
      ),
    );
  }
}