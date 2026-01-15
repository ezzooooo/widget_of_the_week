import 'package:flutter/material.dart';

class MyAnimatedIconWidget extends StatefulWidget {
  const MyAnimatedIconWidget({super.key});

  @override
  State<MyAnimatedIconWidget> createState() => _MyAnimatedIconWidgetState();
}

class _MyAnimatedIconWidgetState extends State<MyAnimatedIconWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            MyAnimatedIconItem(animation: _animation),
            AnimatedIcon(
              icon: AnimatedIcons.arrow_menu,
              progress: _animation,
              size: 32,
            ),
            AnimatedIcon(
              icon: AnimatedIcons.close_menu,
              progress: _animation,
              size: 32,
            ),
            AnimatedIcon(
              icon: AnimatedIcons.ellipsis_search,
              progress: _animation,
              size: 32,
            ),
            AnimatedIcon(
              icon: AnimatedIcons.event_add,
              progress: _animation,
              size: 32,
            ),
            AnimatedIcon(
              icon: AnimatedIcons.home_menu,
              progress: _animation,
              size: 32,
            ),
            AnimatedIcon(
              icon: AnimatedIcons.list_view,
              progress: _animation,
              size: 32,
            ),
            AnimatedIcon(
              icon: AnimatedIcons.menu_arrow,
              progress: _animation,
              size: 32,
            ),
            AnimatedIcon(
              icon: AnimatedIcons.menu_close,
              progress: _animation,
              size: 32,
            ),
            AnimatedIcon(
              icon: AnimatedIcons.menu_home,
              progress: _animation,
              size: 32,
            ),
            AnimatedIcon(
              icon: AnimatedIcons.pause_play,
              progress: _animation,
              size: 32,
            ),
            AnimatedIcon(
              icon: AnimatedIcons.play_pause,
              progress: _animation,
              size: 32,
            ),
            AnimatedIcon(
              icon: AnimatedIcons.search_ellipsis,
              progress: _animation,
              size: 32,
            ),
            AnimatedIcon(
              icon: AnimatedIcons.view_list,
              progress: _animation,
              size: 32,
            ),
            AnimatedIcon(
              icon: AnimatedIcons.add_event,
              progress: _animation,
              size: 32,
            ),
            IconButton(
              onPressed: () {
                if (_animationController.isCompleted) {
                  _animationController.reverse();
                } else {
                  _animationController.forward();
                }
              },
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}

class MyAnimatedIconItem extends StatefulWidget {
  const MyAnimatedIconItem({super.key, required Animation<double> animation})
    : _animation = animation;

  final Animation<double> _animation;

  @override
  State<MyAnimatedIconItem> createState() => _MyAnimatedIconItemState();
}

class _MyAnimatedIconItemState extends State<MyAnimatedIconItem> {
  @override
  Widget build(BuildContext context) {
    return AnimatedIcon(
      icon: AnimatedIcons.add_event,
      progress: widget._animation,
      size: 32,
    );
  }
}
