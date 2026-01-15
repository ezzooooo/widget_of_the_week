import 'package:flutter/material.dart';

class MyOpcacityPage extends StatefulWidget {
  const MyOpcacityPage({super.key});

  @override
  State<MyOpcacityPage> createState() => _MyOpcacityPageState();
}

class _MyOpcacityPageState extends State<MyOpcacityPage> {
  double _opacity = 1.0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _opacity = 0.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Stateful Widget')),
      body: Stack(
        children: [
          AnimatedOpacity(
            opacity: 1 - _opacity,
            duration: const Duration(seconds: 1),
            child: const Icon(Icons.add, size: 100, color: Colors.red),
            onEnd: () {
              print('animated opacity end');
            },
          ),
          MyOpacityWidget(opacity: _opacity),
        ],
      ),
    );
  }
}

class MyOpacityWidget extends StatefulWidget {
  const MyOpacityWidget({super.key, required double opacity})
    : _opacity = opacity;

  final double _opacity;

  @override
  State<MyOpacityWidget> createState() => _MyOpacityWidgetState();
}

class _MyOpacityWidgetState extends State<MyOpacityWidget> {
  @override
  void initState() {
    print('MyOpacityWidget initState');
    super.initState();
  }

  @override
  void dispose() {
    print('MyOpacityWidget dispose');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: widget._opacity,
      duration: const Duration(seconds: 1),
      child: Container(width: 100, height: 100, color: Colors.blue),
    );
  }
}
