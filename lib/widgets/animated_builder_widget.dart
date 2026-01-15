import 'dart:math';

import 'package:flutter/material.dart';

class MyAnimatedBuilderWidget extends StatefulWidget {
  const MyAnimatedBuilderWidget({super.key});

  @override
  State<MyAnimatedBuilderWidget> createState() =>
      _MyAnimatedBuilderWidgetState();
}

class _MyAnimatedBuilderWidgetState extends State<MyAnimatedBuilderWidget>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late AnimationController _animationController2;
  late AnimationController _animationController3;
  late Animation<double> _animation;
  late Animation<double> _animation2;
  late Animation<Color?> _animation3;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 5).animate(_animationController);

    _animationController.repeat();

    _animationController2 = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _animation2 = Tween<double>(
      begin: 0,
      end: pi * 2,
    ).animate(_animationController2);
    _animationController2.repeat();

    _animationController3 = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _animation3 = ColorTween(
      begin: Colors.red,
      end: Colors.blue,
    ).animate(_animationController3);

    _animationController3.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _animationController2.dispose();
    _animationController3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const MyWidget(),
              // Transform.rotate(
              //   angle: _animation.value,
              //   child: Icon(Icons.add, size: 100, color: Colors.red),
              // ),
              Stack(
                children: [
                  Center(
                    child: Image.asset(
                      'assets/images/test.png',
                      width: 100,
                      height: 100,
                    ),
                  ),
                  Center(
                    child: AnimatedBuilder(
                      animation: _animation,
                      builder: (context, child) {
                        print('AnimatedBuilder build');

                        return Transform.rotate(
                          angle: _animation2.value,
                          child: Transform.scale(
                            scale: _animation.value,
                            child: Container(
                              color: _animation3.value,
                              child: child,
                            ),
                          ),
                        );
                      },
                      child: const MyWidget(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    print('MyWidget build');
    return const SizedBox(width: 100, height: 100);
  }
}
