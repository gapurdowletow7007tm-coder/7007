import 'package:flutter/material.dart';

void main() {
  runApp(const MessengerApp());
}

class MessengerApp extends StatelessWidget {
  const MessengerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Mesajlar'),
        ),
        body: const Center(
          child: Text('Sohbetler burada yer alacak'),
        ),
      ),
    );
  }
}
