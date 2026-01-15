import 'package:flutter/material.dart';

class MyTodoItem extends StatefulWidget {
  const MyTodoItem({super.key});

  @override
  State<MyTodoItem> createState() => _MyTodoItemState();
}

class _MyTodoItemState extends State<MyTodoItem> {
  // 회원가입 할 때 이용약관, -> 개인정보 수집 동의.
  bool _isDone = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      color: _isDone ? Colors.green : Colors.red,
      child: Row(
        children: [
          const Text('Todo Item'),
          IconButton(
            onPressed: () {
              setState(() {
                _isDone = !_isDone;
              });
            },
            icon: const Icon(Icons.check),
          ),
        ],
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin {
  int _counter = 0;
  Color _color1 = Colors.red;
  Color _color2 = Colors.blue;
  final Duration _duration = const Duration(milliseconds: 1000);
  double _width = 100;
  double _height = 100;
  BorderRadius _borderRadius = BorderRadius.circular(16);
  double _rotationX = 0;

  late AnimationController _animationController;
  late Animation<double> _animation;

  void _incrementCounter() {
    if (_animationController.isCompleted) {
      _animationController.reverse();
    } else {
      _animationController.forward();
    }

    setState(() {
      _counter++;
      final tempColor = _color1;
      _color1 = _color2;
      _color2 = tempColor;

      _width = 200;
      _height = 200;
      _borderRadius = BorderRadius.circular(999);
      _rotationX = 360;
    });
  }

  @override
  void initState() {
    _animationController = AnimationController(
      duration: _duration,
      vsync: this,
    );
    _animationController.addListener(() {
      setState(() {
        //
      });
    });
    _animation = Tween<double>(
      begin: 100,
      end: 200,
    ).animate(_animationController);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Container(
              width: _animation.value,
              height: _animation.value,
              color: Colors.red,
            ),
            Wrap(
              direction: Axis.horizontal,
              spacing: 10,
              runSpacing: 10,
              children: [
                AnimatedContainer(
                  duration: _duration,
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: _borderRadius,
                  ),
                  width: _width,
                  height: _height,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  curve: Curves.bounceOut,
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: _borderRadius,
                  ),
                  width: _width,
                  height: _height,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: _borderRadius,
                  ),
                  width: _width,
                  height: _height,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color1,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
                AnimatedContainer(
                  duration: _duration,
                  decoration: BoxDecoration(
                    color: _color2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: const Text('Button 1'),
                ),
              ],
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 100,
              itemBuilder: (context, index) {
                return ListTile(title: Text('Item $index'));
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
