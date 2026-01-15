import 'package:flutter/material.dart';
import 'package:widget_of_the_week/widgets/inherited_widget.dart';

class MySpacerWidget extends StatelessWidget {
  const MySpacerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final myInheritedWidget = MyInheritedWidget.of(context);

    return Scaffold(
      body: SafeArea(
        child: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('${myInheritedWidget.count}'),
            const Spacer(flex: 1),
            const Text('2'),
            const Spacer(flex: 2),
            const Text('3'),
            const Spacer(flex: 3),
            const Text('4'),
            const Spacer(flex: 4),
            const Text('5'),
            const Spacer(flex: 5),
            const Text('6'),
            const Spacer(flex: 6),
            IconButton(onPressed: () {}, icon: const Icon(Icons.add)),
            const MyItemWidget(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          myInheritedWidget.incrementCount();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
