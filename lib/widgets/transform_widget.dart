import 'dart:math';

import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart' as vm;

class MyTransformWidget extends StatefulWidget {
  const MyTransformWidget({super.key});

  @override
  State<MyTransformWidget> createState() => _MyTransformWidgetState();
}

class _MyTransformWidgetState extends State<MyTransformWidget> {
  Offset _offset = Offset.zero; // changed

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Transform.flip(
                  flipX: true,
                  child: Image.asset(
                    'assets/images/test.png',
                    width: 300,
                    height: 300,
                  ),
                ),

                Transform.rotate(
                  angle: pi / 4,
                  child: Image.asset(
                    'assets/images/test.png',
                    width: 300,
                    height: 300,
                  ),
                ),

                Transform.scale(
                  scale: 2,
                  child: Image.asset(
                    'assets/images/test.png',
                    width: 300,
                    height: 300,
                  ),
                ),

                Transform.translate(
                  offset: const Offset(50, 100),
                  child: Image.asset(
                    'assets/images/test.png',
                    width: 300,
                    height: 300,
                  ),
                ),

                Transform(
                  transform: Matrix4.compose(
                    vm.Vector3(100, 0, 0),
                    vm.Quaternion.axisAngle(vm.Vector3(0, 0, 1), pi / 4),
                    vm.Vector3(2, 2, 1),
                  ),
                  child: Image.asset(
                    'assets/images/test.png',
                    width: 300,
                    height: 300,
                  ),
                ),

                Transform(
                  // Transform widget
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001) // perspective
                    ..rotateX(0.01 * _offset.dy) // changed
                    ..rotateY(-0.01 * _offset.dx), // changed
                  alignment: FractionalOffset.center,
                  child: GestureDetector(
                    // new
                    onPanUpdate: (details) =>
                        setState(() => _offset += details.delta),
                    onDoubleTap: () => setState(() => _offset = Offset.zero),
                    child: Image.asset(
                      'assets/images/test.png',
                      width: 300,
                      height: 300,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
