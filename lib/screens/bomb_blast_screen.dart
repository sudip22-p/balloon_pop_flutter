import 'package:flutter/material.dart';
import 'package:pop_the_balloon/common/routes/asset_routes.dart';
import 'package:pop_the_balloon/common/widgets/svg_viewer.dart';
import 'package:pop_the_balloon/screens/final_score_screen.dart';
import 'package:pop_the_balloon/utils/sound_manager.dart';

class BombBlastScreen extends StatefulWidget {
  final double finalScore;

  const BombBlastScreen({super.key, required this.finalScore});

  @override
  State<BombBlastScreen> createState() => _BombBlastScreenState();
}

class _BombBlastScreenState extends State<BombBlastScreen> {
  @override
  void initState() {
    super.initState();

    //playing the blast sound
    SoundManager.play("bomb_blast");
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) =>
                FinalScoreScreen(finalScore: widget.finalScore),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body:
      body: Container(
        padding: const EdgeInsets.only(bottom: 32),
        width: double.infinity,
        height: double.infinity,
        color: Theme.of(context).primaryColor.withOpacity(0.3),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              child: Container(
                padding: EdgeInsets.all(16),
                color: Theme.of(context).primaryColor,
                width: MediaQuery.of(context).size.width,
                child: Center(
                  child: const Text(
                    'Pop the Balloon',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 24,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: double.infinity,
              width: double.infinity,
              child: SvgViewer.fromAsset(
                path: AssetRoutes.bomb_blast,
                size: 100,
              ),
            ),
            Positioned(
              bottom: 0,
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Center(
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white70,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    margin: EdgeInsets.only(bottom: 16),
                    child: Text(
                      "Be aware of the bombs, don't pop them!",
                      style: TextStyle(
                        fontSize: 16,
                        color: const Color.fromARGB(156, 0, 0, 0),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
