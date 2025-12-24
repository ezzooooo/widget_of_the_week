import 'package:flutter/material.dart';

class MyFadeTransitionWidget extends StatefulWidget {
  const MyFadeTransitionWidget({super.key, required this.color});

  final Color color;

  @override
  State<MyFadeTransitionWidget> createState() => _MyFadeTransitionWidgetState();
}

class _MyFadeTransitionWidgetState extends State<MyFadeTransitionWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _opacityAnimation;
  late Animation<Alignment> _alignmentAnimation;

  @override
  void initState() {
    _animationController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );

    _opacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).chain(CurveTween(curve: Curves.easeInOut)).animate(_animationController);

    _alignmentAnimation = Tween<Alignment>(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).chain(CurveTween(curve: Curves.easeInOut)).animate(_animationController);

    _animationController.addListener(() {
      if (_animationController.isCompleted) {
        _animationController.reverse();
      } else if (_animationController.isDismissed) {
        _animationController.forward();
      }
    });

    _animationController.forward();

    super.initState();
  }

  @override
  void dispose() {
    print('MyFadeTransitionWidget dispose: ${widget.color}');

    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('MyFadeTransitionWidget build: ${widget.color}');

    return
    // caffold(
    //   appBar: AppBar(title: Text('My Fade Transition Widget')),
    //   body:
    Center(
      child: AlignTransition(
        alignment: _alignmentAnimation,
        child: RotationTransition(
          turns: _opacityAnimation,
          child: Container(width: 100, height: 100, color: widget.color),
        ),
      ),
      // ),
    );
  }
}
