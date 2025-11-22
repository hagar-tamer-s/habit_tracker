import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:habit_tracker/calendar.dart';
import 'package:habit_tracker/habits_page.dart';
import 'package:habit_tracker/moods_page.dart';
import 'add_page.dart';

int _selectedIndex = 0;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  void _navigateBottomBar(int index){
    setState((){
      _selectedIndex = index;
    });
  }

  final List _pages = [
    const Calendar(),
    const HabitsPage(),
    const AddPage(),
    const MoodPage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent.shade100,
      body: _pages[_selectedIndex],

      //App Bar
      appBar: AppBar(
        title: Container(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 14),
          decoration: BoxDecoration(
              color: Colors.deepPurple.shade400,            // background color of the bubble
              borderRadius: BorderRadius.circular(30)
          ),
          child: Text('Today', style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.blueGrey.shade100,
          ),),
        ),
        centerTitle: true,

        backgroundColor: Colors.deepPurpleAccent.shade100,
        elevation: 0,
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.calendar_month_rounded)),
        ],
      ),

      //Drawer
      drawer: Drawer(
        backgroundColor: Colors.deepPurple.shade200,
        child: Column(
          children: <Widget>[
            DrawerHeader(
              child: Builder(
                  builder: (context) {
                    return Image.asset('assets/images/note.jpg');
                  }
              ),
            ),
            ListTile(
              leading: Icon(Icons.star),
              title: Text('Rate Us'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/rateus'); },
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Settings'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/settings');},
            ),
          ],
        ),
      ),
      bottomNavigationBar: CurvedNavigationBar(
        onTap: _navigateBottomBar,
        color: Colors.deepPurple.shade400,
        backgroundColor: Colors.deepPurpleAccent.shade100,
        animationDuration: Duration(milliseconds: 400),
        items: [
          Icon(Icons.calendar_today_rounded, color: Colors.blueGrey.shade200),
          Icon(Icons.list_alt_rounded, color: Colors.blueGrey.shade200),
          Icon(Icons.add_circle, color: Colors.blueGrey.shade200),
          Icon(Icons.tag_faces_rounded, color: Colors.blueGrey.shade200),
        ],
      ),
    );
  }
}