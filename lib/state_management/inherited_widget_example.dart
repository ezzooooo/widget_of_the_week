import 'package:flutter/material.dart';

/// InheritedWidget 예시
/// 모든 하위 위젯이 데이터 변경 시 rebuild됩니다
/// InheritedModel과 달리 aspect를 구분할 수 없어서,
/// 하나의 속성이 변경되어도 모든 위젯이 rebuild됩니다
class UserInheritedWidget extends InheritedWidget {
  final String name;
  final int age;
  final Color favoriteColor;

  const UserInheritedWidget({
    super.key,
    required this.name,
    required this.age,
    required this.favoriteColor,
    required super.child,
  });

  static UserInheritedWidget? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<UserInheritedWidget>();
  }

  @override
  bool updateShouldNotify(UserInheritedWidget oldWidget) {
    return name != oldWidget.name || // or
        age != oldWidget.age || // or
        favoriteColor != oldWidget.favoriteColor;
  }
}

/// InheritedWidget 사용 예시 화면
class InheritedWidgetExample extends StatefulWidget {
  const InheritedWidgetExample({super.key});

  @override
  State<InheritedWidgetExample> createState() => _InheritedWidgetExampleState();
}

class _InheritedWidgetExampleState extends State<InheritedWidgetExample> {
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
      '🔄 InheritedWidgetExample build() - name: $_name, age: $_age, color: $_favoriteColor',
    );

    return UserInheritedWidget(
      name: _name,
      age: _age,
      favoriteColor: _favoriteColor,
      child: Scaffold(
        appBar: AppBar(title: const Text('InheritedWidget 예시')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'InheritedWidget은 데이터가 변경되면',
                style: TextStyle(fontSize: 16),
              ),
              const Text(
                '모든 하위 위젯이 rebuild됩니다',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 40),
              // 이름만 표시하는 위젯 (하지만 나이나 색상이 변경되어도 rebuild됨)
              const NameDisplayWidget(),
              const SizedBox(height: 20),
              // 나이만 표시하는 위젯 (하지만 이름이나 색상이 변경되어도 rebuild됨)
              const AgeDisplayWidget(),
              const SizedBox(height: 20),
              // 색상만 표시하는 위젯 (하지만 이름이나 나이가 변경되어도 rebuild됨)
              const ColorDisplayWidget(),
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

/// 이름만 표시하는 위젯
/// InheritedWidget을 사용하므로, 이름/나이/색상 중 어떤 것이 변경되어도 rebuild됩니다
class NameDisplayWidget<T> extends StatefulWidget {
  const NameDisplayWidget({super.key});

  @override
  State<NameDisplayWidget<T>> createState() => _NameDisplayWidgetState<T>();
}

class _NameDisplayWidgetState<T> extends State<NameDisplayWidget<T>> {
  @override
  Widget build(BuildContext context) {
    final inherited = UserInheritedWidget.of(context);
    if (inherited == null) {
      return const Text('데이터를 찾을 수 없습니다');
    }

    // InheritedWidget은 aspect를 구분할 수 없으므로,
    // 이름/나이/색상 중 어떤 것이 변경되어도 이 위젯이 rebuild됩니다
    print(
      '🔄 NameDisplayWidget build() - name: ${inherited.name} (모든 속성 변경 시 rebuild됨)',
    );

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

/// 나이만 표시하는 위젯
/// InheritedWidget을 사용하므로, 이름/나이/색상 중 어떤 것이 변경되어도 rebuild됩니다
class AgeDisplayWidget extends StatelessWidget {
  const AgeDisplayWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final inherited = UserInheritedWidget.of(context);
    if (inherited == null) {
      return const Text('데이터를 찾을 수 없습니다');
    }

    // InheritedWidget은 aspect를 구분할 수 없으므로,
    // 이름/나이/색상 중 어떤 것이 변경되어도 이 위젯이 rebuild됩니다
    print(
      '🔄 AgeDisplayWidget build() - age: ${inherited.age} (모든 속성 변경 시 rebuild됨)',
    );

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

/// 색상만 표시하는 위젯
/// InheritedWidget을 사용하므로, 이름/나이/색상 중 어떤 것이 변경되어도 rebuild됩니다
class ColorDisplayWidget extends StatelessWidget {
  const ColorDisplayWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final inherited = UserInheritedWidget.of(context);
    if (inherited == null) {
      return const Text('데이터를 찾을 수 없습니다');
    }

    // InheritedWidget은 aspect를 구분할 수 없으므로,
    // 이름/나이/색상 중 어떤 것이 변경되어도 이 위젯이 rebuild됩니다
    print(
      '🔄 ColorDisplayWidget build() - color: ${inherited.favoriteColor} (모든 속성 변경 시 rebuild됨)',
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
