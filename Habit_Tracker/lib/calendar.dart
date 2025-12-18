import 'package:flutter/material.dart';

class Calendar extends StatefulWidget {
  const Calendar({super.key});

  @override
  State<Calendar> createState() => _CalendarState();
}
class _CalendarState extends State<Calendar> {
  int selectedDay = DateTime.now().weekday;
  Map<int, List<Map<String, dynamic>>> habitsByDay = {
    1: [
      {"name": "Read", "icon": Icons.book, "progress": 0.20},
      {"name": "Exercise", "icon": Icons.fitness_center, "progress": 0.40},
      {"name": "Meditate", "icon": Icons.self_improvement, "progress": 0.10},
      {"name": "Drink Water", "icon": Icons.water_drop, "progress": 0.60},
    ],
    2: [
      {"name": "Yoga", "icon": Icons.self_improvement, "progress": 0.30},
      {"name": "Study 1 hour", "icon": Icons.menu_book, "progress": 0.50},
      {"name": "Walk 3K steps", "icon": Icons.directions_walk, "progress": 0.20},
    ],
    3: [
      {"name": "Read", "icon": Icons.book, "progress": 0.70},
      {"name": "Sleep Early", "icon": Icons.nightlight_round, "progress": 0.10},
      {"name": "Drink Water", "icon": Icons.water_drop, "progress": 0.80},
      {"name": "Exercise", "icon": Icons.fitness_center, "progress": 0.30},
    ],

    4: [
      {"name": "Journal", "icon": Icons.edit_note, "progress": 0.50},
      {"name": "Study", "icon": Icons.school, "progress": 0.40},
      {"name": "Meditate", "icon": Icons.self_improvement, "progress": 0.25},
    ],

    5: [
      {"name": "Exercise", "icon": Icons.fitness_center, "progress": 0.60},
      {"name": "Drink Water", "icon": Icons.water_drop, "progress": 0.90},
      {"name": "Read", "icon": Icons.book, "progress": 0.40},
      {"name": "Stretch", "icon": Icons.accessibility_new, "progress": 0.10},
    ],

    6: [
      {"name": "Clean Room", "icon": Icons.cleaning_services, "progress": 0.50},
      {"name": "Meal Prep", "icon": Icons.restaurant_menu, "progress": 0.20},
      {"name": "Walk", "icon": Icons.directions_walk, "progress": 0.70},
    ],

    7: [
      {"name": "Family Time", "icon": Icons.family_restroom, "progress": 0.40},
      {"name": "Read Quran", "icon": Icons.menu_book, "progress": 0.10},
      {"name": "Plan Week", "icon": Icons.calendar_month, "progress": 0.0},
      {"name": "Relax", "icon": Icons.spa, "progress": 0.60},
    ],
  };

  final List<String> weekDays = ["M", "T", "W", "T", "F", "S", "S"];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> habitsForToday =
        habitsByDay[selectedDay] ?? [];

    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent.shade100,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade400,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  "Habits",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey.shade100,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(7, (index) {
                    int dayNumber = index + 1;
                    bool isSelected = selectedDay == dayNumber;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedDay = dayNumber;
                        });
                      },
                      child: Column(
                        children: [
                          Text(
                            weekDays[index],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.w500,
                              color: isSelected
                                  ? Colors.deepPurple
                                  : Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 6),
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: isSelected
                                ? Colors.deepPurple
                                : Colors.white,
                            child: Text(
                              "${15 + index}",
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black87,
                                fontSize: 15,
                              ),
                            ),
                          )
                        ],
                      ),
                    );
                  })),
            ),

            const SizedBox(height: 25),
            Expanded(
              child: habitsForToday.isEmpty
                  ? Center(
                child: Text(
                  "No habits for this day",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.blueGrey.shade900,
                  ),
                ),
              )
                  : ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                itemCount: habitsForToday.length,
                itemBuilder: (context, index) {
                  final habit = habitsForToday[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        Icon(habit["icon"],
                            color: Colors.deepPurple, size: 30),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            habit["name"],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 50,
                          width: 50,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CircularProgressIndicator(
                                value: habit["progress"],
                                strokeWidth: 6,
                                color: Colors.deepPurple,
                                backgroundColor:
                                Colors.deepPurple.shade100,
                              ),
                              Text(
                                "${(habit["progress"] * 100).round()}%",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}