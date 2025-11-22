import 'package:flutter/material.dart';

class settings extends StatelessWidget {
  const settings({super.key});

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
          child: Icon(Icons.settings),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.deepPurple.shade300,
        items: [
          BottomNavigationBarItem(label: 'back',icon: IconButton(onPressed: (){ Navigator.pop(context); } ,
              icon: Icon(Icons.arrow_back_ios_new_rounded))),

          BottomNavigationBarItem(label: 'settings',icon: Icon(Icons.settings))
        ],
      ),
    );
  }
}