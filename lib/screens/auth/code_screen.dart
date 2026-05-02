import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CodeScreen extends StatefulWidget {
  final VoidCallback onSuccess;

  const CodeScreen({super.key, required this.onSuccess});

  @override
  State<CodeScreen> createState() => _CodeScreenState();
}

class _CodeScreenState extends State<CodeScreen> {
  final int length = 6;
  final String correctCode = "000000";

  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;

  @override
  void initState() {
    super.initState();
    controllers = List.generate(length, (_) => TextEditingController());
    focusNodes = List.generate(length, (_) => FocusNode());
  }

  void verifyCode() {
    String entered = controllers.map((c) => c.text).join();

    if (entered == correctCode) {
      widget.onSuccess(); // 🔥 THIS triggers MainScreen
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Invalid Code"),
          content: const Text("Try again"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                for (var c in controllers) c.clear();
                FocusScope.of(context).requestFocus(focusNodes[0]);
              },
              child: const Text("OK"),
            )
          ],
        ),
      );
    }
  }

  Widget buildBox(int index) {
    return SizedBox(
      width: 45,
      child: TextField(
        controller: controllers[index],
        focusNode: focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          counterText: "",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty) {
            if (index < length - 1) {
              FocusScope.of(context).requestFocus(focusNodes[index + 1]);
            } else {
              FocusScope.of(context).unfocus();
            }
          } else {
            if (index > 0) {
              FocusScope.of(context).requestFocus(focusNodes[index - 1]);
            }
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Enter Code")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Text("Enter 6-digit code", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(length, buildBox),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: verifyCode,
              child: const Text("Verify"),
            ),
          ],
        ),
      ),
    );
  }
}