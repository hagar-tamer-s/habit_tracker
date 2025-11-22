import 'package:flutter/material.dart';

class RateUs extends StatelessWidget {
  const RateUs({super.key});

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
          child: Icon(Icons.star),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.deepPurple.shade300,
        items: [
          BottomNavigationBarItem(label: 'back',icon: IconButton(onPressed: (){ Navigator.pop(context); } ,
              icon: Icon(Icons.arrow_back_ios_new_rounded))),

          BottomNavigationBarItem(label: 'rate',icon: Icon(Icons.star_border_purple500_sharp))
        ],
      ),
    );
  }
}