import 'package:flutter/material.dart';
import 'package:flutter_application_5/screens/home.dart';
import 'package:flutter_application_5/screens/second.dart';
import 'package:flutter_application_5/screens/third.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Home(),
      routes: {
        '/home': (context) => const Home(),
        '/screen2': (context) => const Second(),
        '/third': (context) => const Third(),
      },
    );
  }
}
