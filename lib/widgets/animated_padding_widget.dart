import 'package:flutter/material.dart';

class MyAnimatedPaddingWidget extends StatefulWidget {
  const MyAnimatedPaddingWidget({super.key});

  @override
  State<MyAnimatedPaddingWidget> createState() =>
      _MyAnimatedPaddingWidgetState();
}

class _MyAnimatedPaddingWidgetState extends State<MyAnimatedPaddingWidget> {
  double _padding = 0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _padding = 100;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AnimatedPadding(
          duration: const Duration(seconds: 1),
          padding: EdgeInsets.all(_padding),
          child: Container(width: 100, height: 100, color: Colors.red),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [TextField()]),
      ),
    );
  }
}
