import 'package:flutter/material.dart';
import 'package:widget_of_the_week/hero/hero_detail_page.dart';

class ImageGridViewListItem extends StatelessWidget {
  const ImageGridViewListItem({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MyHeroDetailPage(index: index),
          ),
        );
      },
      child: Hero(
        tag: 'my_image_$index',
        child: Image.asset('assets/images/test.png', width: 200, height: 200),
      ),
    );
  }
}
