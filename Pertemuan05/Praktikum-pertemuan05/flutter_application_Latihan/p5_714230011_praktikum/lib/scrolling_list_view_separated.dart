import 'package:flutter/material.dart';

class ScrollingScreen extends StatelessWidget {
  const ScrollingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scrolling Example')),
      body: ListView(
        children: <Widget>[
          for (var i = 1; i <= 4; i++)
            Container(
              height: 250,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                border: Border.all(color: Colors.black),
              ),
              child: Center(
                child: Text('$i', style: const TextStyle(fontSize: 50)),
              ),
            ),
        ],
      ),
    );
  }
}
