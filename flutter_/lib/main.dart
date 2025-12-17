import 'package:flutter/material.dart';

void main() {
  runApp(MyApp()); Bu
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Salon App')),
        body: Center(child: Text('Selamat Datang!')),
      ),
    );
  }
}