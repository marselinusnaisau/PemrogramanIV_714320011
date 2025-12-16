import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/second_screen.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('First Screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return const SecondScreen();
                },
              ),
            );
          },
          child: const Text('Pindah Screen'),
        ),
      ),
    );
  }
}
