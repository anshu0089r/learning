import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',

      // Theme kept ✅
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
      ),

      home: const MyHomePage(),
    );
  }
}

// ✅ Changed to StatefulWidget
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  DateTime time = DateTime.now(); // ✅ moved outside build

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),

      body: Center(
        child: SizedBox(
          width: 300,
          height: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Current Time: $time',
                style: const TextStyle(fontSize: 32),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    time = DateTime.now(); // ✅ update works now
                  });
                },
                child: const Text('Current Time'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}