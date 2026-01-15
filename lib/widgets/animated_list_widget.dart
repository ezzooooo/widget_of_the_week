import 'package:flutter/material.dart';

class MyAnimatedListWidget extends StatefulWidget {
  const MyAnimatedListWidget({super.key});

  @override
  State<MyAnimatedListWidget> createState() => _MyAnimatedListWidgetState();
}

class _MyAnimatedListWidgetState extends State<MyAnimatedListWidget> {
  final _animatedListKey = GlobalKey<AnimatedListState>();
  final _itemList = ['Apple', 'Banana', 'Cherry'];

  void _addItem() {
    _itemList.add('Item ${_itemList.length + 1}');
    _animatedListKey.currentState?.insertItem(
      _itemList.length - 1,
      duration: const Duration(seconds: 1),
    );
  }

  void _removeItem(int index) {
    // 인덱스 범위 체크
    if (index < 0 || index >= _itemList.length) {
      return;
    }

    // 삭제할 항목의 값을 미리 저장
    final removedItem = _itemList[index];

    // 리스트에서 먼저 제거 (애니메이션 시작 전)
    _itemList.removeAt(index);

    _animatedListKey.currentState?.removeItem(index, (context, animation) {
      // 1.0 ~ 0.0
      return MyAnimatedListItem(
        animation: animation,
        item: removedItem, // 미리 저장한 값 사용
        onRemove: () {
          // 콜백 내부에서는 더 이상 호출하지 않음
        },
      );
    }, duration: const Duration(seconds: 1));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: AnimatedList(
          key: _animatedListKey,
          initialItemCount: _itemList.length,
          itemBuilder: (context, index, animation) {
            // 0.0 ~ 1.0
            return MyAnimatedListItem(
              animation: animation,
              item: _itemList[index],
              onRemove: () {
                _removeItem(index);
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addItem,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class MyAnimatedListItem extends StatelessWidget {
  const MyAnimatedListItem({
    super.key,
    required this.animation,
    required this.item,
    required this.onRemove,
  });

  final Animation<double> animation;
  final String item;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizeTransition(
          sizeFactor: animation.drive(Tween<double>(begin: 0.0, end: 2.0)),
          child: AlignTransition(
            alignment: animation.drive(
              Tween<Alignment>(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ).chain(CurveTween(curve: Curves.easeOut)),
            ),
            child: FadeTransition(
              opacity: animation.drive(Tween<double>(begin: 0.0, end: 1.0)),
              child: SizedBox(
                width: 300,
                height: 50,
                child: ListTile(
                  title: Container(color: Colors.red, child: Text(item)),
                  trailing: IconButton(
                    onPressed: onRemove,
                    icon: const Icon(Icons.delete),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
