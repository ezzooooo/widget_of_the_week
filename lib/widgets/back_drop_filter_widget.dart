import 'package:flutter/material.dart';

class MyBackDropFilterWidget extends StatefulWidget {
  const MyBackDropFilterWidget({super.key});

  @override
  State<MyBackDropFilterWidget> createState() => _MyBackDropFilterWidgetState();
}

class _MyBackDropFilterWidgetState extends State<MyBackDropFilterWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const SafeArea(child: SizedBox(child: ChatMessage())),
      floatingActionButton: FloatingActionButton.large(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}

class ChatMessage extends StatefulWidget {
  const ChatMessage({super.key});

  @override
  State<ChatMessage> createState() => _ChatMessageState();
}

class _ChatMessageState extends State<ChatMessage> {
  bool _isBlur = true;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isBlur = false;
        });
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          const SingleChildScrollView(
            child: Column(
              children: [
                Text('asdf'),
                Text('asdf'),
                Text('asdf'),
                Text('asdf'),
                Text('asdf'),
                Text('asdf'),
                Text('asdf'),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 16,
            child: TextButton(
              onPressed: () {
                print('항상 떠있는 메세지');
              },
              child: const Text('항상 떠있는 메세지'),
            ),
          ),
        ],
      ),
    );
  }
}
