import 'package:flutter/material.dart';
import 'package:techlink/Screens/welcom_screen.dart';


void main() {
  runApp(const TechlinkApp());
}

class TechlinkApp extends StatelessWidget {
  const TechlinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Techlink',
      home: const WelcomeScreen(), // navigate to separate file
    );
  }
}
