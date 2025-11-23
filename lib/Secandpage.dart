import 'package:flutter/material.dart';

class Secandpage extends StatelessWidget {
  const Secandpage({super.key});

  @override
  Widget build(BuildContext context) {
    // استقبال البيانات القادمة من الصفحة الأولى
    final String text = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(title: const Text("Second Page")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            Text(
              "النص القادم من الصفحة الأولى:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              text,
              style: const TextStyle(fontSize: 24, color: Colors.blue),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("رجوع"),
            ),
          ],
        ),
      ),
    );
  }
}