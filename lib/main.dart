import 'package:flutter/material.dart';

void main() {
  runApp(PetTrainerApp());
}

class PetTrainerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Train Your Pet',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: PetTrainerHomePage(),
    );
  }
}

class PetTrainerHomePage extends StatefulWidget {
  @override
  _PetTrainerHomePageState createState() => _PetTrainerHomePageState();
}

class _PetTrainerHomePageState extends State<PetTrainerHomePage> {
  int _clickCount = 0;

  void _incrementCounter() {
    setState(() {
      _clickCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Train Your Pet'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome to the Pet Trainer app!',
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(height: 20),
              Text(
                'You have pressed the button $_clickCount times.',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _incrementCounter,
                child: Text('Click me'),
              ),
            ],
          ),
        ));
  }
}
