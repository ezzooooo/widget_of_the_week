import 'package:flutter/material.dart';
import 'package:widget_of_the_week/widgets/fade_in_image_widget.dart';

class MySliverAppBarWidget extends StatefulWidget {
  const MySliverAppBarWidget({super.key});

  @override
  State<MySliverAppBarWidget> createState() => _MySliverAppBarWidgetState();
}

class _MySliverAppBarWidgetState extends State<MySliverAppBarWidget> {
  // snap 옵션 + Container width 안먹는 현상

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    print(width);

    return Scaffold(
      // appBar: AppBar(title: Text('My Sliver App Bar Widget1')),
      body: CustomScrollView(
        scrollDirection: Axis.vertical,
        slivers: [
          const SliverAppBar(
            title: Text('My Sliver App Bar Widget'),
            floating: true,
            // pinned: true,
            snap: true,
          ),

          SliverList.builder(
            itemCount: 5,
            itemBuilder: (context, index) {
              return Container(
                width: 100,
                height: 100,
                color: index % 2 == 0 ? Colors.blue : Colors.red,
              );
            },
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 12)),

          SliverGrid.builder(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 150,
              // childAspectRatio: 9 / 16,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: 100,
            itemBuilder: (context, index) {
              return MyFadeInImageWidget(index: index);
            },
          ),

          SliverGrid.count(
            crossAxisCount: 4,
            children: List.generate(
              100,
              (index) => MyColorContainer(index: index),
            ),
          ),
        ],
      ),
    );
  }
}

class MyColorContainer extends StatelessWidget {
  const MyColorContainer({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    print('MyColorContainer build: $index');

    return Container(
      width: 100,
      height: 100,
      color: index % 3 == 0
          ? Colors.blue
          : index % 3 == 1
          ? Colors.red
          : Colors.green,
    );
  }
}
