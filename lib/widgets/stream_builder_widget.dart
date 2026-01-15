import 'dart:async';

import 'package:flutter/material.dart';

class MyStreamBuilderWidget extends StatefulWidget {
  const MyStreamBuilderWidget({super.key});

  @override
  State<MyStreamBuilderWidget> createState() => _MyStreamBuilderWidgetState();
}

class _MyStreamBuilderWidgetState extends State<MyStreamBuilderWidget> {
  List<int> numberList = [];
  Stream<int>? stream;
  StreamSubscription<int>? streamSubscription;
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    stream = getStream().asBroadcastStream();

    streamSubscription = stream?.where((int num) => num % 10 == 0).listen((
      int num,
    ) async {
      setState(() {
        numberList.insert(0, num);
      });

      // _scrollController.animateTo(
      //   _scrollController.position.maxScrollExtent,
      //   duration: Duration(milliseconds: 100),
      //   curve: Curves.easeInOut,
      // );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: ListView.builder(
                reverse: true,
                controller: _scrollController,
                itemCount: numberList.length,
                itemBuilder: (context, index) {
                  return Text(numberList[index].toString());
                },
              ),
            ),
            Expanded(
              child: StreamBuilder(
                stream: stream,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return Center(child: Text(snapshot.data.toString()));
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          streamSubscription?.pause();
          streamSubscription?.resume();
        },
        child: const Icon(Icons.stop),
      ),
    );
  }
}

Stream<int> getStream() async* {
  for (int i = 0; i < 100000000; i++) {
    await Future.delayed(const Duration(microseconds: 1));
    yield i;
  }
}
