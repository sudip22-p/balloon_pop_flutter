import 'package:flutter/material.dart';
import 'package:pop_the_balloon/screens/bomb_blast_screen.dart';
import 'package:pop_the_balloon/screens/final_score_screen.dart';
import 'package:pop_the_balloon/screens/game_starter_page.dart';
import 'package:pop_the_balloon/screens/game_home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: MaterialApp(
        initialRoute: '/',
        routes: {
          '/home': (context) => const GameHomePage(),
          '/bomb_blast': (context) => const BombBlastScreen(),
          '/final_score': (context) => const FinalScoreScreen(),
        },
        debugShowCheckedModeBanner: false,
        title: 'Pop the Balloon',
        theme: ThemeData(primaryColor: Color(0xFF2563EB), useMaterial3: true),
        home: const GameStarterPage(),
      ),
    );
  }
}
