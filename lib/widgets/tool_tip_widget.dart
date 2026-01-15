import 'package:flutter/material.dart';

class MyToolTipWidget extends StatelessWidget {
  const MyToolTipWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Tooltip(
            message: 'This is a tooltip',
            verticalOffset: -100,
            triggerMode: TooltipTriggerMode.longPress,
            textStyle: const TextStyle(fontSize: 30),
            waitDuration: const Duration(seconds: 1),
            onTriggered: () {
              // Sound Play
              print('tooltip triggered');
            },
            child: Image.asset('assets/images/test.png'),
          ),
          IconButton(
            onPressed: () {
              print('icon button pressed');
            },
            icon: const Icon(Icons.add),
            tooltip: 'This is a Add Button',
          ),
        ],
      ),
    );
  }
}
