import 'package:flutter/material.dart';
import 'package:widget_of_the_week/hero/image_grid_view_list_item.dart';

class MyHeroPage extends StatelessWidget {
  const MyHeroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Align(
        alignment: Alignment.bottomCenter,
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 16 / 9,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          itemBuilder: (context, index) => ImageGridViewListItem(index: index),
        ),
      ),
    );
  }
}
