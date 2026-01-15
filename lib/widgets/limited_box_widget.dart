import 'package:flutter/material.dart';

class MyLimitedBoxWidget extends StatelessWidget {
  const MyLimitedBoxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              alignment: Alignment.center,
              width: 300,
              height: 300,
              child: LimitedBox(
                maxWidth: 100,
                maxHeight: 100,
                child: Container(color: Colors.red),
              ),
            ),
            Container(
              alignment: Alignment.center,
              width: 300,
              height: 300,
              child: SizedBox(
                width: 100,
                height: 100,
                child: Container(color: Colors.blue),
              ),
            ),
          ],
        ),
        // ListView.builder(
        //   scrollDirection: Axis.horizontal,
        //   itemCount: 100,
        //   itemBuilder: (context, index) => Align(
        //     child: LimitedBox(
        //       maxWidth: 50,
        //       maxHeight: 100,
        //       child: Container(
        //         color: index % 2 == 0 ? Colors.red : Colors.blue,
        //       ),
        //     ),
        //   ),
        // ),
      ),
    );
  }
}
