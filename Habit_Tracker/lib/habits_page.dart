import 'package:flutter/material.dart';


class HabitsPage extends StatelessWidget {
  const HabitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent.shade100,
      body: Center(
        child: Container(
          height: 200,
          width: 200,
          color: Colors.purple,
          padding: EdgeInsets.all(25),
          child: Icon(Icons.list_alt_rounded),
        ),
      ),

    );
  }
}