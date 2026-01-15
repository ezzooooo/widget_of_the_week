import 'package:flutter/material.dart';

class MyMediaQueryWidget extends StatefulWidget {
  const MyMediaQueryWidget({super.key});

  @override
  State<MyMediaQueryWidget> createState() => _MyMediaQueryWidgetState();
}

class _MyMediaQueryWidgetState extends State<MyMediaQueryWidget> {
  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    print('viewInsets: ${mediaQuery.viewInsets.top}'); // 스테이터스 바 높이
    print('viewInsets: ${mediaQuery.viewInsets.bottom}'); // 하단의 노치 + 키보드 높이
    print('viewPadding: ${mediaQuery.viewPadding.top}'); // 스테이터스 바 높이
    print('viewPadding: ${mediaQuery.viewPadding.bottom}'); // 하단의 노치 + 키보드 높이
    print('size: ${mediaQuery.size.width}'); // 화면 너비
    print('size: ${mediaQuery.size.height}'); // 화면 높이
    print('orientation: ${mediaQuery.orientation}');
    print('textScaler: ${mediaQuery.textScaler}');
    print('textScaler.scale(14): ${mediaQuery.textScaler.scale(14)}');
    print('devicePixelRatio: ${mediaQuery.devicePixelRatio}');

    return const Scaffold(
      body: SafeArea(child: Row(children: [Text('a'), Text('b'), Text('c')])),
    );
  }
}
