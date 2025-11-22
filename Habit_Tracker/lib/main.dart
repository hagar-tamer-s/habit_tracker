import 'package:flutter/material.dart';
import 'package:habit_tracker/rateus.dart';
import 'package:habit_tracker/settings.dart';
import 'home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
   const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
      routes:{
        '/settings': (context) => settings(),
        '/rateus': (context) => RateUs(),
      },
    );
  }
}
