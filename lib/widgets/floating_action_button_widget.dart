import 'package:flutter/material.dart';

class MyFloatingActionButtonWidget extends StatefulWidget {
  const MyFloatingActionButtonWidget({super.key});

  @override
  State<MyFloatingActionButtonWidget> createState() =>
      _MyFloatingActionButtonWidgetState();
}

class _MyFloatingActionButtonWidgetState
    extends State<MyFloatingActionButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Floating Action Button Widget')),
      floatingActionButton:
          // FloatingActionButton.extended(
          //   onPressed: () {},
          //   icon: Icon(Icons.add),
          //   label: Text('글쓰기'),
          // ),
          // FloatingActionButton.large(onPressed: () {}, child: Icon(Icons.add)),
          // FloatingActionButton.small(onPressed: () {}, child: Icon(Icons.add)),
          FloatingActionButton(
            onPressed: () {},
            // elevation: 0,
            focusColor: Colors.blue,
            hoverColor: Colors.green,
            splashColor: Colors.black,
            child: const Icon(Icons.add),
          ),
      // Row(
      //   mainAxisAlignment: MainAxisAlignment.end,
      //   children: [IconButton(onPressed: () {}, icon: Icon(Icons.add))],
      // ),
      bottomNavigationBar: const BottomAppBar(color: Colors.yellow),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
