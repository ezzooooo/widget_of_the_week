import 'package:flutter/material.dart';

class MyAbsorbPointerWidget extends StatefulWidget {
  const MyAbsorbPointerWidget({super.key});

  @override
  State<MyAbsorbPointerWidget> createState() => _MyAbsorbPointerWidgetState();
}

class _MyAbsorbPointerWidgetState extends State<MyAbsorbPointerWidget> {
  bool _isAbsorbPointer = false;

  void _onPressed() {
    print('onPressed');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            AbsorbPointer(
              absorbing: _isAbsorbPointer,
              child: Column(
                children: [
                  IconButton(onPressed: _onPressed, icon: const Icon(Icons.add)),
                  IconButton(onPressed: _onPressed, icon: const Icon(Icons.remove)),
                  IconButton(onPressed: _onPressed, icon: const Icon(Icons.refresh)),
                ],
              ),
            ),

            // Image.asset('assets/images/test.png', width: 100, height: 100),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _isAbsorbPointer = !_isAbsorbPointer;
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
