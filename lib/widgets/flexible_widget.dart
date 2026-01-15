import 'package:flutter/material.dart';

class MyFlexibleWidget extends StatelessWidget {
  const MyFlexibleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Text('a'),
            const Column(children: [Text('b'), Text('c'), Text('d')]),
            Flexible(
              child: Container(color: Colors.red, child: const Text('e')),
            ),
          ],
        ),
      ),
    );
  }
}
