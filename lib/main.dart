import 'package:flutter/material.dart';
import 'package:project_1/screens/signup_screen.dart';
import 'package:project_1/screens/splash_screen.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Navigation Example',
      home: CreateAccountScreen(), // Directly set the LoginScreen as the home screen
    );
  }
}