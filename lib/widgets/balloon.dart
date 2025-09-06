import 'package:flutter/material.dart';
import 'package:pop_the_balloon/common/routes/asset_routes.dart';
import 'package:pop_the_balloon/common/widgets/svg_viewer.dart';
import 'dart:math';
import 'package:pop_the_balloon/constants.dart';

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
    });
    // reset animation: from below screen (-100) to above screen (screenHeight + 100)
    _animation = Tween<double>(
      begin: balloonY,
      // begin: -100,
      end: screenHeight + 100,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));

    _controller
      ..duration =
          Duration(seconds: 3 + _random.nextInt(9)) // 3–12s float
      ..reset()
      ..forward();
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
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
              widget.incrementScore();
              setState(() {
                balloonImage = AssetRoutes.balloon_burst;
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
              size: 100,
              colorFilter: ColorFilter.mode(randomColor, BlendMode.srcIn),
            ),
          ),
        );
      },
    );
  }
}
