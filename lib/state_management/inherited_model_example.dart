import 'package:flutter/material.dart';

/// InheritedModel 예시
/// 특정 aspect에 따라 선택적으로 업데이트를 받을 수 있습니다
class UserInheritedModel extends InheritedModel<String> {
  final String name;
  final int age;
  final Color favoriteColor;

  const UserInheritedModel({
    super.key,
    required this.name,
    required this.age,
    required this.favoriteColor,
    required super.child,
  });

  static UserInheritedModel? of(BuildContext context, {String? aspect}) {
    return InheritedModel.inheritFrom<UserInheritedModel>(
      context,
      aspect: aspect,
    );
  }

  @override
  bool updateShouldNotify(UserInheritedModel oldWidget) {
    return name != oldWidget.name ||
        age != oldWidget.age ||
        favoriteColor != oldWidget.favoriteColor;
  }

  @override
  bool updateShouldNotifyDependent(
    UserInheritedModel oldWidget,
    Set<String> dependencies,
  ) {
    // 특정 aspect가 변경되었을 때만 해당 aspect를 구독하는 위젯만 rebuild
    return (dependencies.contains('name') && name != oldWidget.name) ||
        (dependencies.contains('age') && age != oldWidget.age) ||
        (dependencies.contains('color') &&
            favoriteColor != oldWidget.favoriteColor);
  }
}

/// InheritedModel 사용 예시 화면
class InheritedModelExample extends StatefulWidget {
  const InheritedModelExample({super.key});

  @override
  State<InheritedModelExample> createState() => _InheritedModelExampleState();
}

class _InheritedModelExampleState extends State<InheritedModelExample> {
  String _name = '홍길동';
  int _age = 25;
  Color _favoriteColor = Colors.blue;

  void _changeName() {
    setState(() {
      _name = _name == '홍길동' ? '김철수' : '홍길동';
    });
  }

  void _changeAge() {
    setState(() {
      _age = _age == 25 ? 30 : 25;
    });
  }

  void _changeColor() {
    setState(() {
      _favoriteColor = _favoriteColor == Colors.blue
          ? Colors.red
          : _favoriteColor == Colors.red
          ? Colors.green
          : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    print(
      '🔄 InheritedModelExample build() - name: $_name, age: $_age, color: $_favoriteColor',
    );
    return UserInheritedModel(
      name: _name,
      age: _age,
      favoriteColor: _favoriteColor,
      child: Scaffold(
        appBar: AppBar(title: const Text('InheritedModel 예시')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'InheritedModel은 특정 aspect만 구독하면',
                style: TextStyle(fontSize: 16),
              ),
              const Text(
                '해당 aspect가 변경될 때만 rebuild됩니다',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 40),
              // 이름만 구독하는 위젯
              const NameDisplay(),
              const SizedBox(height: 20),
              // 나이만 구독하는 위젯
              const AgeDisplay(),
              const SizedBox(height: 20),
              // 색상만 구독하는 위젯
              const ColorDisplay(),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _changeName,
                child: const Text('이름 변경'),
              ),
              const SizedBox(height: 10),
              ElevatedButton(onPressed: _changeAge, child: const Text('나이 변경')),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _changeColor,
                child: const Text('좋아하는 색상 변경'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 이름만 구독하는 위젯 (이름이 변경될 때만 rebuild)
class NameDisplay extends StatelessWidget {
  const NameDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final inherited = UserInheritedModel.of(context, aspect: 'name');

    if (inherited == null) {
      return const Text('데이터를 찾을 수 없습니다');
    }

    // 'name' aspect만 구독하므로, 이름이 변경될 때만 rebuild됩니다
    print('🔄 NameDisplay build() - name: ${inherited.name} (aspect: name)');

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '이름: ${inherited.name}',
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}

/// 나이만 구독하는 위젯 (나이가 변경될 때만 rebuild)
class AgeDisplay extends StatelessWidget {
  const AgeDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final inherited = UserInheritedModel.of(context, aspect: 'age');
    if (inherited == null) {
      return const Text('데이터를 찾을 수 없습니다');
    }

    // 'age' aspect만 구독하므로, 나이가 변경될 때만 rebuild됩니다
    print('🔄 AgeDisplay build() - age: ${inherited.age} (aspect: age)');

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '나이: ${inherited.age}',
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}

/// 색상만 구독하는 위젯 (색상이 변경될 때만 rebuild)
class ColorDisplay extends StatelessWidget {
  const ColorDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final inherited = UserInheritedModel.of(context, aspect: 'color');
    if (inherited == null) {
      return const Text('데이터를 찾을 수 없습니다');
    }

    // 'color' aspect만 구독하므로, 색상이 변경될 때만 rebuild됩니다
    print(
      '🔄 ColorDisplay build() - color: ${inherited.favoriteColor} (aspect: color)',
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: inherited.favoriteColor.withOpacity(0.3),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: inherited.favoriteColor, width: 2),
      ),
      child: Text(
        '좋아하는 색상: ${inherited.favoriteColor.toString()}',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: inherited.favoriteColor,
        ),
      ),
    );
  }
}
