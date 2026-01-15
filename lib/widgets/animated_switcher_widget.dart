import 'package:flutter/material.dart';

class MyAnimatedSwitcherWidget extends StatefulWidget {
  const MyAnimatedSwitcherWidget({super.key});

  @override
  State<MyAnimatedSwitcherWidget> createState() =>
      _MyAnimatedSwitcherWidgetState();
}

class _MyAnimatedSwitcherWidgetState extends State<MyAnimatedSwitcherWidget> {
  bool _isFirstWidget = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              width: 200,
              height: 200,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),

                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(scale: animation, child: child),
                  );
                },
                child: _isFirstWidget
                    ? _buildFirstWidget()
                    : _buildSecondWidget(),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _isFirstWidget = !_isFirstWidget;
          });
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }

  Widget _buildFirstWidget() {
    return Center(child: CircularProgressIndicator());
  }

  Widget _buildSecondWidget() {
    return Container(
      alignment: Alignment.center,
      key: const ValueKey('second_widget'),
      width: 100,
      height: 100,
      color: Colors.blue,
      child: Icon(Icons.remove, size: 100, color: Colors.white),
    );
  }
}
