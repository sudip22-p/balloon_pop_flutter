import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameStarterPage extends StatefulWidget {
  const GameStarterPage({super.key});

  @override
  State<GameStarterPage> createState() => _GameStarterPageState();
}

class _GameStarterPageState extends State<GameStarterPage> {
  @override
  void initState() {
    super.initState();
    //initialize highscore and isSoundOn in shared preferences
    SharedPreferences.getInstance().then((prefs) {
      if (!prefs.containsKey('highScore')) {
        prefs.setInt('highScore', 0);
      }
      if (!prefs.containsKey('isSoundOn')) {
        prefs.setBool('isSoundOn', true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pop the Balloon',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).primaryColor,
        centerTitle: true,
        foregroundColor: Colors.white,
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(vertical: 32),
        width: double.infinity,
        height: double.infinity,
        color: Theme.of(context).primaryColor.withAlpha(77),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Spacer(),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    'Balloon Pop !',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  SizedBox(height: 12),
                  const Text(
                    'Click or tap the balloons to pop them and score points!',
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 24),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushNamed(context, '/home');
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.play_arrow_outlined, size: 24),
                        SizedBox(width: 8),
                        const Text(
                          'Start Game',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white70,
                borderRadius: BorderRadius.circular(8),
              ),
              margin: EdgeInsets.only(bottom: 16),
              child: Text(
                "Tap balloons to pop them!",
                style: TextStyle(
                  fontSize: 16,
                  color: const Color.fromARGB(156, 0, 0, 0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
