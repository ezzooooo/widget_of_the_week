import 'package:flutter/material.dart';

class MyAnimatedPositionedWidget extends StatefulWidget {
  const MyAnimatedPositionedWidget({super.key});

  @override
  State<MyAnimatedPositionedWidget> createState() =>
      _MyAnimatedPositionedWidgetState();
}

class _MyAnimatedPositionedWidgetState
    extends State<MyAnimatedPositionedWidget> {
  double _top = 0;
  double _left = 0;

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _top = 100;
        _left = 100;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    final centerX = width / 2 - 50;
    final centerY = height / 2 - 50;

    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: width,
          height: height,
          child: Stack(
            children: [
              Positioned(
                left: centerX,
                top: centerY,
                child: FlutterLogo(size: 100),
              ),
              AnimatedPositioned(
                duration: const Duration(seconds: 1),
                top: centerY + _top,
                left: centerX + _left,
                child: FlutterLogo(size: 100),
              ),
              AnimatedPositioned(
                duration: const Duration(seconds: 1),
                top: centerY - _top,
                left: centerX + _left,
                child: FlutterLogo(size: 100),
              ),
              AnimatedPositioned(
                duration: const Duration(seconds: 1),
                top: centerY + _top,
                left: centerX - _left,
                child: FlutterLogo(size: 100),
              ),
              AnimatedPositioned(
                duration: const Duration(seconds: 1),
                top: centerY - _top,
                left: centerX - _left,
                child: FlutterLogo(size: 100),
              ),
              AnimatedPositioned(
                duration: const Duration(seconds: 1),
                top: centerY + _top,
                left: centerX,
                child: FlutterLogo(size: 100),
              ),
              AnimatedPositioned(
                duration: const Duration(seconds: 1),
                top: centerY - _top,
                left: centerX,
                child: FlutterLogo(size: 100),
              ),
              AnimatedPositioned(
                duration: const Duration(seconds: 1),
                top: centerY,
                left: centerX - _left,
                child: FlutterLogo(size: 100),
              ),
              AnimatedPositioned(
                duration: const Duration(seconds: 1),
                top: centerY,
                left: centerX + _left,
                child: FlutterLogo(size: 100),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
