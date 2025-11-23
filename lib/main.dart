import 'package:flutter/material.dart';
import 'Secandpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/secand': (context) => const Secandpage(),
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller1 = TextEditingController();
  final TextEditingController controller2 = TextEditingController();

  /// زر نسخ النص من الحقل الأول للثاني
  void copyText() {
    controller2.text = controller1.text;
  }

  /// زر الانتقال للصفحة الثانية مع تمرير البيانات
  void goToSecondPage() {
    Navigator.pushNamed(
      context,
      '/secand',
      arguments: controller1.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Page")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // textfield 1
            TextField(
              controller: controller1,
              decoration: InputDecoration(
                labelText: 'Enter your text',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // textfield 2
            TextField(
              controller: controller2,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Copied text',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: copyText,
              child: const Text("نسخ النص للحقل الثاني"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: goToSecondPage,
              child: const Text("الذهاب للصفحة الثانية"),
            ),
          ],
        ),
      ),
    );
  }
}