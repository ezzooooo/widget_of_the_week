import 'package:flutter/material.dart';

class MyTableWidget extends StatefulWidget {
  const MyTableWidget({super.key});

  @override
  State<MyTableWidget> createState() => _MyTableWidgetState();
}

class _MyTableWidgetState extends State<MyTableWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Table(
        columnWidths: {
          0: FixedColumnWidth(40),
          1: FixedColumnWidth(60),
          2: FixedColumnWidth(60),
        },
        defaultColumnWidth: IntrinsicColumnWidth(),
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        border: TableBorder.all(color: Colors.black),
        children: [
          TableRow(children: [Text('순번'), Text('이름'), Text('나이')]),
          TableRow(children: [Text('1'), Text('홍길동'), SizedBox()]),
        ],
      ),
    );
  }
}
