import 'package:flutter/material.dart';

class MyItemWidget extends StatelessWidget {
  const MyItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final count = MyInheritedWidget.of(context).count;

    return Text('Item $count');
  }
}

class MyInheritedRoot extends StatefulWidget {
  const MyInheritedRoot({super.key, required this.child});

  final Widget child;

  @override
  State<MyInheritedRoot> createState() => _MyInheritedRootState();
}

class _MyInheritedRootState extends State<MyInheritedRoot> {
  int count = 0;
  String appName = 'My App';
  List<String> itemList = [];
  List<String> cartList = [];

  void _incrementCount() {
    setState(() {
      count++;
    });
  }

  void _addItemToCart() {
    setState(() {
      cartList.add('Item ${cartList.length + 1}');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MyInheritedWidget(
      count: count,
      appName: appName,
      itemList: List.unmodifiable(itemList),
      cartList: List.unmodifiable(cartList),
      incrementCount: _incrementCount,
      addItemToCart: _addItemToCart,
      child: widget.child,
    );
  }
}

class MyInheritedWidget extends InheritedWidget {
  final int count;
  final String appName;
  final List<String> itemList;
  final List<String> cartList;
  final VoidCallback incrementCount;
  final VoidCallback addItemToCart;

  const MyInheritedWidget({
    super.key,
    required this.count,
    required this.appName,
    required this.itemList,
    required this.cartList,
    required this.incrementCount,
    required this.addItemToCart,
    required super.child,
  });

  @override
  bool updateShouldNotify(MyInheritedWidget oldWidget) {
    return count != oldWidget.count || appName != oldWidget.appName;
  }

  static MyInheritedWidget of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<MyInheritedWidget>()!;
  }
}
