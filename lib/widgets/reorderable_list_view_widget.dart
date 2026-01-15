import 'package:flutter/material.dart';

class MyReorderableListViewWidget extends StatefulWidget {
  const MyReorderableListViewWidget({super.key});

  @override
  State<MyReorderableListViewWidget> createState() =>
      _MyReorderableListViewWidgetState();
}

class _MyReorderableListViewWidgetState
    extends State<MyReorderableListViewWidget> {
  final _itemList = ['Apple', 'Banana', 'Cherry'];
  bool _isEditing = false;
  bool _isSaving = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reorderable ListView'),
        actions: [
          if (_isEditing)
            IconButton(
              onPressed: _isSaving ? null : _onSave,
              icon: _isSaving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.check),
              tooltip: '저장',
            )
          else
            IconButton(
              onPressed: _onEdit,
              icon: const Icon(Icons.edit),
              tooltip: '편집',
            ),
        ],
      ),
      body: SafeArea(
        child: _isEditing ? _buildReorderableList() : _buildNormalList(),
      ),
    );
  }

  Widget _buildNormalList() {
    return ListView.builder(
      itemCount: _itemList.length,
      itemBuilder: (context, index) {
        return _NormalListItem(
          key: ValueKey(_itemList[index]),
          item: _itemList[index],
        );
      },
    );
  }

  Widget _buildReorderableList() {
    return ReorderableListView.builder(
      itemCount: _itemList.length,
      buildDefaultDragHandles: false,
      itemBuilder: (context, index) {
        return _ReorderableListItem(
          key: ValueKey(_itemList[index]),
          item: _itemList[index],
          index: index,
        );
      },
      onReorder: _onReorder,
    );
  }

  void _onEdit() {
    setState(() {
      _isEditing = true;
    });
  }

  Future<void> _onSave() async {
    setState(() {
      _isSaving = true;
    });

    // API 호출 시뮬레이션
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      _isSaving = false;
      _isEditing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('저장되었습니다.'), duration: Duration(seconds: 2)),
    );
  }

  void _onReorder(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }

    setState(() {
      final item = _itemList.removeAt(oldIndex);
      _itemList.insert(newIndex, item);
    });
  }
}

class _NormalListItem extends StatelessWidget {
  const _NormalListItem({super.key, required this.item});

  final String item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Material(
        color: Colors.red,
        child: ListTile(title: Text(item)),
      ),
    );
  }
}

class _ReorderableListItem extends StatelessWidget {
  const _ReorderableListItem({
    super.key,
    required this.item,
    required this.index,
  });

  final String item;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Material(
        color: Colors.red,
        child: ListTile(
          title: Text(item),
          trailing: ReorderableDragStartListener(
            index: index,
            child: const Icon(Icons.drag_handle),
          ),
        ),
      ),
    );
  }
}
