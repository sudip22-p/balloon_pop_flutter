import 'package:flutter/material.dart';
import 'package:pop_the_balloon/common/routes/asset_routes.dart';
import 'package:pop_the_balloon/common/widgets/svg_viewer.dart';
import 'package:pop_the_balloon/utils/sound_manager.dart';

class BombBlastScreen extends StatefulWidget {
  const BombBlastScreen({super.key});

  @override
  State<BombBlastScreen> createState() => _BombBlastScreenState();
}

class _BombBlastScreenState extends State<BombBlastScreen> {
  double? finalScore;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (finalScore == null) {
      final args = ModalRoute.of(context)!.settings.arguments as Map?;
      finalScore = args?['finalScore'];
      //playing the blast sound
      SoundManager.play("bomb_blast");
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) {
          Navigator.pushReplacementNamed(
            context,
            '/final_score',
            arguments: {'finalScore': finalScore},
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body:
      body: Container(
        padding: const EdgeInsets.only(bottom: 32),
        width: double.infinity,
        height: double.infinity,
        color: Theme.of(context).primaryColor.withAlpha(77),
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
                path: AssetRoutes.bombBlast,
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
