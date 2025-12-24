import 'package:flutter/material.dart';

class MyHeroDetailPage extends StatelessWidget {
  const MyHeroDetailPage({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Hero(
        tag: 'my_image_$index',
        child: Image.asset('assets/images/test.png'),
      ),
    );
  }
}
