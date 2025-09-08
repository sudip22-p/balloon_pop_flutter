import 'package:flutter/material.dart';
import 'package:pop_the_balloon/utils/sound_manager.dart';
import 'package:pop_the_balloon/widgets/balloon.dart';
import 'package:pop_the_balloon/widgets/bomb.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

class GameHomePage extends StatefulWidget {
  const GameHomePage({super.key});

  @override
  State<GameHomePage> createState() => _GameHomePageState();
}

class _GameHomePageState extends State<GameHomePage> {
  int highScore = 0;
  int timeMinutes = 2;
  int timeSeconds = 2;
  double score = 0;
  int refreshKey = 0;
  IconData soundIcon = Icons.volume_up_outlined;
  Timer? _timer;
  void incrementScore() {
    setState(() {
      score += 1;
    });
  }

  void resetScore() {
    setState(() {
      refreshKey++;
      score = 0;
      timeMinutes = 2;
      timeSeconds = 2;
    });
  }

  void changeSoundMode(IconData soundIcon) async {
    if (soundIcon == Icons.volume_up) {
      SoundManager.stop();
    } else {
      SoundManager.play("background_music");
    }
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isSoundOn = prefs.getBool('isSoundOn') ?? true;
    prefs.setBool('isSoundOn', !isSoundOn);
    fetchSoundIcon();
  }

  void fetchSoundIcon() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isSoundOn = prefs.getBool('isSoundOn') ?? true;
    if (isSoundOn) {
      setState(() {
        soundIcon = Icons.volume_up;
      });
    } else {
      setState(() {
        soundIcon = Icons.volume_off;
      });
    }
  }

  void gameOver() {
    Navigator.pushReplacementNamed(
      context,
      '/bomb_blast',
      arguments: {'finalScore': score},
    );
  }

  void gameOverWithoutBlast() {
    Navigator.pushReplacementNamed(
      context,
      '/final_score',
      arguments: {'finalScore': score},
    );
  }

  @override
  void initState() {
    fetchSoundIcon();
    super.initState();
    //access and set high score from shared preferences
    SharedPreferences.getInstance().then((prefs) {
      setState(() {
        highScore = prefs.getInt('highScore') ?? 0;
      });
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeMinutes == 2 && timeSeconds == 2) {
        //play background music
        SoundManager.play("background_music");
      }
      if (timeMinutes == 0 && timeSeconds == 5) {
        //play tick tick sound
        SoundManager.stop();
        SoundManager.play("tick_tick");
      }
      if (timeMinutes == 0 && timeSeconds == 0) {
        //add time ended sound
        SoundManager.stop();
        SoundManager.play("times_up");
        timer.cancel();
        gameOverWithoutBlast();
      } else {
        setState(() {
          if (timeSeconds > 0) {
            timeSeconds--;
          } else {
            timeMinutes--;
            timeSeconds = 60;
            timeSeconds--;
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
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
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "HighScore",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                      Text(
                        highScore.toString(),
                        style: TextStyle(
                          fontSize: 24,
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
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
                        style: TextStyle(fontSize: 16, color: Colors.black),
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
                  child: Column(
                    children: [
                      Text(
                        "Timer",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                      Text(
                        "${timeMinutes.toString().padLeft(2, '0')} : ${timeSeconds.toString().padLeft(2, '0')}",
                        style: TextStyle(
                          fontSize: 24,
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        changeSoundMode(soundIcon);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(soundIcon, size: 24),
                      ),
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
