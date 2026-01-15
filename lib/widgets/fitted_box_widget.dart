import 'package:flutter/material.dart';
import 'package:widget_of_the_week/widgets/custom_paint_widget.dart';

class MyFittedBoxWidget extends StatelessWidget {
  const MyFittedBoxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            Container(
              color: Colors.red,
              width: 200,
              height: 200,
              child: const MyCustomPaintWidget(),
            ),
            Expanded(
              child: Container(
                color: Colors.red,
                child: const Column(
                  children: [
                    FittedBox(child: Text('aaasdjiofjsiojffaiafjoaifjio')),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.blue,
                child: const Column(children: [Text('bbb')]),
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.green,
                child: const Column(children: [Text('ccc')]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
