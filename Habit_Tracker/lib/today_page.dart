import 'package:flutter/material.dart';

class TodayPage extends StatefulWidget {
  const TodayPage({super.key});

  @override
  State<TodayPage> createState() => _TodayPageState();
}
class _TodayPageState extends State<TodayPage> {
  List<Map<String, dynamic>> habits = [
    {"name": "Read", "icon": Icons.book, "done": false},
    {"name": "Exercise", "icon": Icons.fitness_center, "done": false},
    {"name": "Meditate", "icon": Icons.self_improvement, "done": true},
    {"name": "Drink Water", "icon": Icons.water_drop, "done": false},
    {"name": "Sleep Early", "icon": Icons.nightlight_round, "done": false},
  ];

  double get progress {
    if (habits.isEmpty) return 0.0;
    final completed = habits.where((h) => h["done"] == true).length;
    return completed / habits.length;
  }

  Color _shadowColor(double opacity) {
    return Color.fromRGBO(0, 0, 0, opacity);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.deepPurpleAccent.shade100,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 12),
          child: Column(
            children: [
              const SizedBox(height: 8),
              const SizedBox(height: 20),

              Expanded(
                child: ListView.builder(
                  itemCount: habits.length,
                  itemBuilder: (context, index) {
                    final habit = habits[index];
                    final bool done = (habit["done"] == true);

                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: _shadowColor(0.06),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(habit["icon"], size: 28, color: Colors.deepPurple),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              habit["name"] ?? '',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: done ? Colors.black54 : Colors.black87,
                              ),
                            ),
                          ),


                          Switch(
                            value: done,
                            onChanged: (val) {
                              setState(() {
                                habits[index]["done"] = val;
                              });
                            },
                            thumbColor: MaterialStateProperty.resolveWith<Color?>(
                                  (states) {
                                if (states.contains(MaterialState.selected)) {
                                  return Colors.deepPurple;
                                }
                                return Colors.grey.shade300;
                              },
                            ),
                            trackColor: MaterialStateProperty.resolveWith<Color?>(
                                  (states) {
                                if (states.contains(MaterialState.selected)) {
                                  return Colors.deepPurple.shade200;
                                }
                                return Colors.grey.shade300;
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 10,
                        backgroundColor: Colors.white,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurple),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${(progress * 100).round()}% completed',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.blueGrey.shade900,
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}