import 'package:flutter/material.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Third Screen'),
      ),
      body: Center(
        child: Text(
          'This is third screen',
          style: Theme.of(context).textTheme.displayLarge,
        ),
      ),
    );
  }
}
