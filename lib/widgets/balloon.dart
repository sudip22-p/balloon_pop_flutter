import 'package:flutter/material.dart';
import 'package:pop_the_balloon/common/routes/asset_routes.dart';
import 'package:pop_the_balloon/common/widgets/svg_viewer.dart';
import 'dart:math';
import 'package:pop_the_balloon/constants.dart';
import 'package:pop_the_balloon/utils/sound_manager.dart';

class Balloon extends StatefulWidget {
  const Balloon({
    super.key,
    required this.incrementScore,
    required this.refreshKey,
  });

  final VoidCallback incrementScore;
  final int refreshKey;

  @override
  State<Balloon> createState() => _BalloonState();
}

class _BalloonState extends State<Balloon> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final Random _random = Random();
  double balloonX = 100;
  double balloonY = 0;
  double maxY = 100;
  double maxX = 100;
  Color randomColor = balloonColors[0];
  String balloonImage = AssetRoutes.balloon;
  double balloonSize = 100;

  void assignRandomDataToBalloon() {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    int randomColorIndex = _random.nextInt(balloonColors.length);

    setState(() {
      balloonX =
          _random.nextDouble() *
          (screenWidth -
              80); //decreasing the balloon size to avoid out of screen isssue..
      // balloonY = -100;
      balloonY = -(100 + _random.nextDouble() * 300);
      maxX = screenWidth - 80;
      maxY = screenHeight - 250;
      randomColor = balloonColors[randomColorIndex];
      balloonSize = 60 + _random.nextDouble() * 60;
    });
    // reset animation: from below screen (-100) to above screen (screenHeight + 100)
    _animation = Tween<double>(
      begin: balloonY,
      // begin: -100,
      end: screenHeight + 100,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));

    _controller
      ..duration =
          Duration(seconds: 5 + _random.nextInt(7)) // 5–12s float
      ..reset()
      ..forward();
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);

    //preloading the sound to prevent delays:
    SoundManager.preload();
    // when a balloon reaches the top, respawn a new one
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        assignRandomDataToBalloon();
      }
    });
    // Initialize _animation with a default Tween
    _animation = Tween<double>(begin: 0, end: 0).animate(_controller);

    // delay because MediaQuery not available directly in initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      assignRandomDataToBalloon();
    });
  }

  @override
  void didUpdateWidget(covariant Balloon oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.refreshKey != oldWidget.refreshKey) {
      assignRandomDataToBalloon();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Positioned(
          bottom: _animation.value,
          left: balloonX,
          child: GestureDetector(
            onTap: () {
              //stop the previous sounds
              SoundManager.stop();
              // play the balloon pop sound
              SoundManager.play("balloon_pop");
              widget.incrementScore();
              setState(() {
                balloonImage = AssetRoutes.balloonBurst;
              });
              Future.delayed(const Duration(milliseconds: 200), () {
                assignRandomDataToBalloon();
                setState(() {
                  balloonImage = AssetRoutes.balloon;
                });
              });
            },
            child: SvgViewer.fromAsset(
              path: balloonImage,
              size: balloonSize,
              colorFilter: ColorFilter.mode(randomColor, BlendMode.srcIn),
            ),
          ),
        );
      },
    );
  }
}
