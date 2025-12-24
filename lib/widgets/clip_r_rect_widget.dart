import 'package:flutter/material.dart';

class MyClipRRectWidget extends StatefulWidget {
  const MyClipRRectWidget({super.key});

  @override
  State<MyClipRRectWidget> createState() => _MyClipRRectState();
}

class _MyClipRRectState extends State<MyClipRRectWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            ClipRRect(
              // clipper: MyRRectClipper(),
              borderRadius: BorderRadius.circular(10),
              child: Image.network('https://picsum.photos/100/100?v=1'),
            ),
            ClipOval(child: Image.network('https://picsum.photos/200/300?v=2')),
            ClipPath(
              clipper: MyCustomClipPath(),
              child: Container(width: 100, height: 100, color: Colors.red),
            ),
            ClipRSuperellipse(
              borderRadius: BorderRadius.circular(10),
              // clipper: MyRSuperEllipseClipper(),
              child: Container(width: 100, height: 100, color: Colors.blue),
            ),
          ],
        ),
      ),
    );
  }
}

class MyCustomClipPath extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(size.width * 4 / 10, size.height * 2 / 5);
    path.lineTo(0, size.height * 2 / 5);
    path.lineTo(size.width * 3 / 10, size.height * 3 / 5);
    path.lineTo(size.width * 1 / 5, size.height);
    path.lineTo(size.width / 2, size.height * 4 / 5);
    path.lineTo(size.width * 4 / 5, size.height);
    path.lineTo(size.width * 7 / 10, size.height * 3 / 5);
    path.lineTo(size.width, size.height * 2 / 5);
    path.lineTo(size.width * 6 / 10, size.height * 2 / 5);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}

class MyRRectClipper extends CustomClipper<RRect> {
  @override
  RRect getClip(Size size) {
    return RRect.fromRectXY(
      Rect.fromCenter(
        center: Offset(size.width / 4, size.height / 4),
        width: size.width,
        height: size.height,
      ),
      size.width / 4,
      size.height / 4,
    );
  }

  @override
  bool shouldReclip(covariant CustomClipper<RRect> oldClipper) {
    // TODO: implement shouldReclip
    throw UnimplementedError();
  }
}

class MyRSuperEllipseClipper extends CustomClipper<RSuperellipse> {
  @override
  RSuperellipse getClip(Size size) {
    return RSuperellipse.fromRectXY(
      Rect.fromCenter(
        center: Offset(size.width / 4, size.height / 4),
        width: size.width,
        height: size.height,
      ),
      size.width / 4,
      size.height / 4,
    );
  }

  @override
  bool shouldReclip(covariant CustomClipper<RSuperellipse> oldClipper) {
    return false;
  }
}
