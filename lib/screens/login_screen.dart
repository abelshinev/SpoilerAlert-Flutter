import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  final VoidCallback onLoginSuccess;

  const LoginScreen({super.key, required this.onLoginSuccess});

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

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LoginFormScreen(onSuccess: onLoginSuccess),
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

//// EMAIL FLOW

class EmailScreen extends StatelessWidget {
  final VoidCallback onSuccess;
  const EmailScreen({super.key, required this.onSuccess});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create account")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("What’s your Email?",
                style: TextStyle(fontSize: 20, color: Colors.purple)),
            const SizedBox(height: 20),
            const TextField(decoration: InputDecoration(hintText: "Email")),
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

//// PHONE FLOW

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
            const Text("Enter phone number",
                style: TextStyle(fontSize: 20, color: Colors.purple)),
            const SizedBox(height: 20),
            const TextField(
                decoration: InputDecoration(hintText: "+91 Phone Number")),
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

//// CODE SCREEN

class CodeScreen extends StatelessWidget {
  final VoidCallback onSuccess;
  const CodeScreen({super.key, required this.onSuccess});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Enter code")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("We sent you a 6 digit code"),
          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              6,
                  (_) => Container(
                width: 40,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PasswordScreen(onSuccess: onSuccess),
                ),
              );
            },
            child: const Text("Next"),
          )
        ],
      ),
    );
  }
}

//// PASSWORD

class PasswordScreen extends StatelessWidget {
  final VoidCallback onSuccess;
  const PasswordScreen({super.key, required this.onSuccess});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create password")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const TextField(
              obscureText: true,
              decoration: InputDecoration(hintText: "Password"),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: onSuccess, // 🔥 KEY LINE
              child: const Text("Finish"),
            )
          ],
        ),
      ),
    );
  }
}

//// LOGIN FORM

class LoginFormScreen extends StatelessWidget {
  final VoidCallback onSuccess;
  const LoginFormScreen({super.key, required this.onSuccess});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(hintText: "Email or Username"),
            ),
            const SizedBox(height: 20),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(hintText: "Password"),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: onSuccess,
              child: const Text("Login"),
            )
          ],
        ),
      ),
    );
  }
}