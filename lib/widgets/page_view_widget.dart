import 'package:flutter/material.dart';
import 'package:widget_of_the_week/widgets/fade_transition_widget.dart';

class MyPageViewWidget extends StatefulWidget {
  const MyPageViewWidget({super.key});

  @override
  State<MyPageViewWidget> createState() => _MyPageViewWidgetState();
}

class _MyPageViewWidgetState extends State<MyPageViewWidget> {
  final _pageController = PageController(viewportFraction: 0.9, initialPage: 1);
  int _currentPage = 1;

  final List<Widget> _pages = [
    const MyFadeTransitionWidget(color: Colors.yellow),
    const MyFadeTransitionWidget(color: Colors.red),
    const MyFadeTransitionWidget(color: Colors.blue),
    const MyFadeTransitionWidget(color: Colors.green),
    const MyFadeTransitionWidget(color: Colors.yellow),
    const MyFadeTransitionWidget(color: Colors.red),
    const MyFadeTransitionWidget(color: Colors.blue),
  ];

  @override
  void initState() {
    _pageController.addListener(() {
      if (_pageController.page != null) {
        // ViewportFraction이 1.0 보다 작을 때에는 전 페이지가 사라지면서 어색할 수 있음
        // if (_pageController.page!.toInt() == 5) {
        //   _pageController.jumpToPage(1);
        // }

        setState(() {
          _currentPage = _pageController.page!.toInt();
        });
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            scrollDirection: Axis.vertical,
            controller: _pageController,
            itemBuilder: (context, index) {
              return _pages[index % _pages.length];
            },
          ),
          // PageView(
          //   controller: _pageController,
          //   scrollDirection: Axis.vertical,
          //   onPageChanged: (value) {
          //     if (_pages.length - 1 == value) {
          //       // 깊은 복사
          //       // final tempList = _pages;

          //       // 얕은 복사 방법들
          //       // final temp = [..._pages];
          //       // final temp = _pages.map((e) => e).toList();
          //       final temp = _pages.toList();
          //       // _pages.addAll(temp);
          //     }
          //   },
          //   children: _pages,
          // ),
          SafeArea(child: Text('Current Page: $_currentPage')),
        ],
      ),
    );
  }
}

class MyPageViewItem extends StatelessWidget {
  const MyPageViewItem({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    print('MyPageViewItem build: $color');

    return Container(color: color);
  }
}
