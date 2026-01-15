import 'package:flutter/material.dart';

class MyValueListenableBuilderWidget extends StatefulWidget {
  const MyValueListenableBuilderWidget({super.key});

  @override
  State<MyValueListenableBuilderWidget> createState() =>
      _MyValueListenableBuilderWidgetState();
}

class _MyValueListenableBuilderWidgetState
    extends State<MyValueListenableBuilderWidget> {
  final ValueNotifier<int> _valueNotifier = ValueNotifier<int>(0);
  final _listNotifier = ValueNotifier<List<String>>([]);
  final _classNotifier = ValueNotifier<MyClass>(MyClass(name: 'test', age: 20));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ValueListenableBuilder(
              valueListenable: _classNotifier,
              builder: (context, value, child) {
                return Row(
                  children: [
                    child!,
                    Text(value.name),
                    Text(value.age.toString()),
                  ],
                );
              },
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      _classNotifier.value = MyClass(
                        name: 'test',
                        age: _classNotifier.value.age! - 1,
                      );
                    },
                    icon: const Icon(Icons.remove),
                  ),
                  IconButton(onPressed: _incrementValue, icon: const Icon(Icons.add)),
                ],
              ),
            ),
            TextButton(
              onPressed: () {
                print('onPressed');
                _valueNotifier.value = _valueNotifier.value + 1;
                _listNotifier.value = [
                  ..._listNotifier.value,
                  'test ${_valueNotifier.value}',
                ];
                // _listNotifier.value = List.from(_listNotifier.value)..add('test ${_valueNotifier.value}');
                // _listNotifier.value = _listNotifier.value.toList()..add('test ${_valueNotifier.value}');
              },
              child: const Text('Add Item'),
            ),
            ValueListenableBuilder(
              valueListenable: _listNotifier,
              builder: (context, value, child) {
                return Expanded(
                  child: ListView.builder(
                    itemCount: value.length,
                    itemBuilder: (context, index) {
                      return Text(value[index]);
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _valueNotifier.value++;
        },
      ),
    );
  }

  void _incrementValue() {
    _valueNotifier.value++;
  }

  void _decrementValue() {
    _valueNotifier.value--;
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    print('MyWidget build');
    return const Placeholder();
  }
}

final list = ['abc', 'def', 'ghi'];

final a = [...list, 'aa'];

class MyClass {
  final String name;
  final int? age;

  MyClass({required this.name, this.age});

  @override
  toString() {
    return 'MyClass(name: $name, age: $age)';
  }
}
