import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MoodPage extends StatefulWidget {
  const MoodPage({super.key});

  @override
  State<MoodPage> createState() => _MoodPageState();
}

class _MoodPageState extends State<MoodPage> {

  final List<_MoodItem> _moods = const [
    _MoodItem(key: 'happy', asset: 'assets/images/happy.png'),
    _MoodItem(key: 'sad', asset: 'assets/images/sad.png'),
    _MoodItem(key: 'furious', asset: 'assets/images/furious.png'),
    _MoodItem(key: 'shy', asset: 'assets/images/shy.png'),
    _MoodItem(key: 'confused', asset: 'assets/images/confused.png'),
    _MoodItem(key: 'cool', asset: 'assets/images/cool.png'),
  ];

  static const String _prefsKey = 'selected_mood_key';

  int _selectedIndex = -1;

  @override
  void initState() {
    super.initState();
    _loadSavedMood();
  }

  Future<void> _loadSavedMood() async {
    final prefs = await SharedPreferences.getInstance();
    final savedKey = prefs.getString(_prefsKey);
    if (savedKey != null) {
      final idx = _moods.indexWhere((m) => m.key == savedKey);
      if (idx != -1) {
        setState(() {
          _selectedIndex = idx;
        });
      }
    }
  }

  Future<void> _saveMood() async {
    if (_selectedIndex < 0 || _selectedIndex >= _moods.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please choose a mood before saving.')),
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final selectedKey = _moods[_selectedIndex].key;
    await prefs.setString(_prefsKey, selectedKey);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mood saved successfully!')),
    );
  }

  void _onTapMood(int index) {
    setState(() {
      if (_selectedIndex == index) {
        _selectedIndex = -1;
      } else {
        _selectedIndex = index;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurpleAccent.shade100,
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent.shade100,
        title: const Text(
          "What's Your Mood Now ?",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: List.generate(_moods.length, (index) {
                final mood = _moods[index];
                final isSelected = index == _selectedIndex;

                return GestureDetector(
                  onTap: () => _onTapMood(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 150,
                    width: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: AssetImage(mood.asset),
                        fit: BoxFit.cover,
                        colorFilter: isSelected
                            ? ColorFilter.mode(
                            Colors.black.withOpacity(0.15), BlendMode.darken)
                            : null,
                      ),
                      boxShadow: isSelected
                          ? [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 8,
                        )
                      ]
                          : null,
                      border: isSelected
                          ? Border.all(
                        color: Colors.white,
                        width: 4,
                      )
                          : null,
                    ),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(10),
                            bottomRight: Radius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 200,
              child: ElevatedButton(
                onPressed: _saveMood,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.deepPurple.shade300,
                  padding: const EdgeInsets.all(10),
                ),
                child: const Text('Save'),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _MoodItem {
  final String key;
  final String asset;
  const _MoodItem({
    required this.key,
    required this.asset,
  });
}
