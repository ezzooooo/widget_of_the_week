import 'package:flutter/material.dart';

class MyAspectRatioWidget extends StatefulWidget {
  const MyAspectRatioWidget({super.key});

  @override
  State<MyAspectRatioWidget> createState() => _MyAspectRatioWidgetState();
}

class _MyAspectRatioWidgetState extends State<MyAspectRatioWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // AspectRatio(
              //   aspectRatio: 16 / 9,
              //   child: MyFadeTransitionWidget(color: Colors.blue),
              // ),
              // AspectRatio(
              //   aspectRatio: 1 / 1,
              //   child: Container(color: Colors.red),
              // ),
              Row(
                children: [
                  LimitedBox(
                    maxWidth: 100,
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.asset(
                        'assets/images/test.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  LimitedBox(
                    maxWidth: 300,
                    child: Container(width: 300, height: 20, color: Colors.red),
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
