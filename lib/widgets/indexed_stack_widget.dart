import 'package:flutter/material.dart';

class MyIndexedStackWidget extends StatefulWidget {
  const MyIndexedStackWidget({super.key});

  @override
  State<MyIndexedStackWidget> createState() => _MyIndexedStackWidgetState();
}

class _MyIndexedStackWidgetState extends State<MyIndexedStackWidget> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [
            MyIndexedStackItemWidget(color: Colors.red),
            MyIndexedStackItemWidget(color: Colors.blue),
            MyIndexedStackItemWidget(color: Colors.green),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class MyIndexedStackItemWidget extends StatefulWidget {
  const MyIndexedStackItemWidget({super.key, required this.color});

  final Color color;

  @override
  State<MyIndexedStackItemWidget> createState() =>
      _MyIndexedStackItemWidgetState();
}

class _MyIndexedStackItemWidgetState extends State<MyIndexedStackItemWidget> {
  int _count = 0;

  @override
  void initState() {
    print('MyIndexedStackItemWidget initState: ${widget.color}');

    super.initState();
  }

  @override
  void dispose() {
    print('MyIndexedStackItemWidget dispose: ${widget.color}');

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('MyIndexedStackItemWidget build: ${widget.color}');
    return SingleChildScrollView(
      child: Column(
        children: [
          Text('Count: $_count'),
          IconButton(
            onPressed: () {
              setState(() {
                _count++;
              });
            },
            icon: Icon(Icons.add, color: widget.color),
          ),
          SizedBox(height: 1000),
          Text('Count: $_count'),
        ],
      ),
    );
  }
}
