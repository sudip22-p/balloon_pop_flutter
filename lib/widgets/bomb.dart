import 'package:flutter/material.dart';
import 'package:pop_the_balloon/common/routes/asset_routes.dart';
import 'package:pop_the_balloon/common/widgets/svg_viewer.dart';
import 'dart:math';

import 'package:pop_the_balloon/constants.dart';

class Bomb extends StatefulWidget {
  const Bomb({super.key, required this.gameOver, required this.refreshKey});

  final VoidCallback gameOver;
  final int refreshKey;

  @override
  State<Bomb> createState() => _BombState();
}

class _BombState extends State<Bomb> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final Random _random = Random();
  double bombX = 100;
  double bombY = 0;
  double maxY = 100;
  double maxX = 100;
  Color randomColor = balloonColors[0];
  double bombSize = 80;

  void assignRandomDataToBomb() {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    int randomColorIndex = _random.nextInt(balloonColors.length);
    setState(() {
      bombX =
          _random.nextDouble() *
          (screenWidth -
              80); //decreasing the bomb size to avoid out of screen isssue..
      // bombY = -100;
      bombY = -(100 + _random.nextDouble() * 300);
      maxX = screenWidth - 80;
      maxY = screenHeight - 250;
      randomColor = balloonColors[randomColorIndex];
      bombSize = 50 + _random.nextDouble() * 50;
    });
    // reset animation: from below screen (-100) to above screen (screenHeight + 100)
    _animation = Tween<double>(
      begin: bombY,
      // begin: -100,
      end: screenHeight + 100,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));

    _controller
      ..duration =
          Duration(seconds: 5 + _random.nextInt(12)) // 5–12s float
      ..reset()
      ..forward();
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
    // when a bomb reaches the top, respawn a new one
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        assignRandomDataToBomb();
      }
    });
    // Initialize _animation with a default Tween
    _animation = Tween<double>(begin: 0, end: 0).animate(_controller);

    // delay because MediaQuery not available directly in initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      assignRandomDataToBomb();
    });
  }

  @override
  void didUpdateWidget(covariant Bomb oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.refreshKey != oldWidget.refreshKey) {
      assignRandomDataToBomb();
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
          left: bombX,
          child: GestureDetector(
            onTap: () {
              widget.gameOver();
            },
            child: SvgViewer.fromAsset(
              path: AssetRoutes.bomb,
              size: bombSize,
              colorFilter: ColorFilter.mode(randomColor, BlendMode.srcIn),
            ),
          ),
        );
      },
    );
  }
}
