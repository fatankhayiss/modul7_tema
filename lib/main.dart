import 'package:flutter/material.dart';
import 'package:fatan_modul7_tema/CustomButton.dart';
// removed unused themedark import
import 'package:fatan_modul7_tema/themelight.dart';
import 'package:fatan_modul7_tema/SecondScreen.dart';
import 'package:fatan_modul7_tema/ThirdScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title : 'Flutter Demo',
      theme : lightTheme,
      home  : const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  String teksButton = "";
  int _selectedIndex = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        title: Text(widget.title),
      ),
      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'You have pushed the button this many times:',

            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text(
              'Custom text',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            TextButton(
                onPressed: () => {
                  Navigator.push(context, 
                      MaterialPageRoute(builder: (context) => SecondScreen()))
                },
                child: Text(
                  'Contoh button'
                ),
              style: Theme.of(context).textButtonTheme.style,
            ),
            CustomButton(
                textData: "Sido Muncul",
            ),
            CustomButton(
                textData: "Tombol ketiga",
            )

          ],
        ),
      ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (int index) {
            if (index == 0) {
              setState(() {
                _selectedIndex = 0;
              });
            } else if (index == 1) {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const SecondScreen()));
            } else if (index == 2) {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const ThirdScreen()));
            }
          },
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.navigate_next), label: 'Second'),
            NavigationDestination(icon: Icon(Icons.more_horiz), label: 'Third'),
          ],
        ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),


      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
