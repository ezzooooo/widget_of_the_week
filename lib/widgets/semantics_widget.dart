import 'package:flutter/material.dart';

class MySemanticsWidget extends StatefulWidget {
  const MySemanticsWidget({super.key});

  @override
  State<MySemanticsWidget> createState() => _MySemanticsWidgetState();
}

class _MySemanticsWidgetState extends State<MySemanticsWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ExcludeSemantics(child: Text('우리만의 앱')),
            Semantics(
              button: true,
              label: '볼륨 증가',
              value: '50',
              hint: '터치하여 볼륨 증가, 꾹 눌러서 볼륨 감소',
              child: GestureDetector(
                onTap: () {
                  print('tap');
                },
                child: Container(width: 100, height: 100, color: Colors.red),
              ),
            ),
            MergeSemantics(
              child: Row(
                children: [
                  Text('1234'),
                  Text(
                    '456',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text('789'),
                ],
              ),
            ),
            Semantics(
              label: '할인 배너',
              image: true,
              child: Image.asset(
                'assets/images/test.png',
                width: 100,
                height: 100,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
