import 'package:flutter/material.dart';

class MyPlaceholderWidget extends StatefulWidget {
  const MyPlaceholderWidget({super.key});

  @override
  State<MyPlaceholderWidget> createState() => _MyPlaceholderWidgetState();
}

class _MyPlaceholderWidgetState extends State<MyPlaceholderWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Placeholder')),
      body: SafeArea(
        child: Column(
          children: [
            _HomeHeader(),
            Expanded(child: _HomeContent()),
            _HomeFooter(),
          ],
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Placeholder(
        fallbackHeight: 100,
        child: Center(child: Text('광고가 들어올 자리')),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.all(8.0),
        child: Placeholder(fallbackWidth: 40),
      ),
      separatorBuilder: (context, index) => SizedBox(width: 10),
      itemCount: 10,
    );
  }
}

class _HomeFooter extends StatelessWidget {
  const _HomeFooter();

  @override
  Widget build(BuildContext context) {
    return Placeholder(fallbackHeight: 60);
  }
}
