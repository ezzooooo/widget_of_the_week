import 'package:flutter/material.dart';

class MyConstrainedBoxWidget extends StatefulWidget {
  const MyConstrainedBoxWidget({super.key});

  @override
  State<MyConstrainedBoxWidget> createState() => _MyConstrainedBoxWidgetState();
}

class _MyConstrainedBoxWidgetState extends State<MyConstrainedBoxWidget> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    double maxWidth = 0;

    if (width < 400) {
      maxWidth = 375;
    } else if (width < 1024) {
      maxWidth = 768;
    } else {
      maxWidth = 1024;
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: maxWidth,
                  maxHeight: maxWidth,
                ),
                child: Container(color: Colors.red),
              ),
              RichText(text: TextSpan()),
              
            ],
          ),
        ),
      ),
    );
  }
}
