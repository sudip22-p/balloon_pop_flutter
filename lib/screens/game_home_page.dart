import 'package:flutter/material.dart';
import 'package:pop_the_balloon/screens/bomb_blast_screen.dart';
import 'package:pop_the_balloon/widgets/balloon.dart';
import 'package:pop_the_balloon/widgets/bomb.dart';

class GameHomePage extends StatefulWidget {
  const GameHomePage({super.key});

  @override
  State<GameHomePage> createState() => _GameHomePageState();
}

class _GameHomePageState extends State<GameHomePage> {
  double score = 0;
  int refreshKey = 0;
  void incrementScore() {
    setState(() {
      score += 1;
    });
  }

  void resetScore() {
    setState(() {
      refreshKey++;
      score = 0;
    });
  }

  void gameOver() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => BombBlastScreen(finalScore: score),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Color(0xFF8AD0EB),
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Score",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      Text(
                        score.toInt().toString(),
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "Tap balloons to pop them!",
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(156, 0, 0, 0),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.mic, size: 24),
                    ),
                    SizedBox(width: 16),
                    GestureDetector(
                      onTap: resetScore,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.refresh, size: 24),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Flexible(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xFF8AD0EB),
                border: Border(
                  top: BorderSide(color: Colors.black26, width: 1),
                ),
              ),
              child: Stack(
                children: [
                  Bomb(gameOver: gameOver, refreshKey: refreshKey),
                  Balloon(
                    incrementScore: incrementScore,
                    refreshKey: refreshKey,
                  ),
                  Balloon(
                    incrementScore: incrementScore,
                    refreshKey: refreshKey,
                  ),
                  Balloon(
                    incrementScore: incrementScore,
                    refreshKey: refreshKey,
                  ),
                  Bomb(gameOver: gameOver, refreshKey: refreshKey),
                  Balloon(
                    incrementScore: incrementScore,
                    refreshKey: refreshKey,
                  ),
                  Balloon(
                    incrementScore: incrementScore,
                    refreshKey: refreshKey,
                  ),
                  Balloon(
                    incrementScore: incrementScore,
                    refreshKey: refreshKey,
                  ),
                  Bomb(gameOver: gameOver, refreshKey: refreshKey),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
