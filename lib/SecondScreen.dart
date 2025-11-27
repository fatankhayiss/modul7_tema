
import 'package:flutter/material.dart';
import 'package:fatan_modul7_tema/ThirdScreen.dart';

class SecondScreen extends StatelessWidget{
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text('Second Screen'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'This is second screen',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => ThirdScreen()))
              },
              child: const Text('Go to Third Screen'),
              style: Theme.of(context).textButtonTheme.style,
            ),
          ],
        ),
      ),
    );
  }
  
}