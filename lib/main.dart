import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Expanded Widget')),
        backgroundColor: Colors.amber,
      ),
      backgroundColor: Colors.amber,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Container(height: 100, width: 100, color: Colors.red),
                // flex: 2,
              ),
              Container(height: 100, width: 100, color: Colors.green),
              Expanded(
                child: Container(height: 100, width: 100, color: Colors.blue),
              ),
            ],
          ),

          Expanded(child: Container(width: 100, color: Colors.red)),
          Container(height: 100, width: 100, color: Colors.green),
          Expanded(child: Container(width: 100, color: Colors.blue)),
        ],
      ),
    );
  }
}
