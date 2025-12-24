import 'package:flutter/material.dart';

class MyCustomPaintWidget extends StatelessWidget {
  const MyCustomPaintWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomPaint(
          painter: MyCustomPainter(),
          size: const Size(300, 500),
        ),
      ),
    );
  }
}

class MyCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final brownPaint = Paint()..color = Colors.green;

    final path = getTrianglePath(
      width: size.width / 5,
      height: size.height / 5,
      centerX: size.width / 2,
      y: 0,
    );
    canvas.drawPath(path, brownPaint);

    final path2 = getTrianglePath(
      y: 50,
      width: size.width / 10 * 3,
      height: size.height / 5,
      centerX: size.width / 2,
    );
    canvas.drawPath(path2, brownPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate != this;
  }

  Path getTrianglePath({
    required double width,
    required double height,
    required double centerX,
    required double y,
  }) {
    final path = Path();
    path.moveTo(centerX, y);
    path.lineTo(centerX - width, y + height);
    path.lineTo(centerX + width, y + height);
    path.close();
    return path;
  }
}
