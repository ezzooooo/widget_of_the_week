import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// 사용자 정보 모델
class UserModel extends ChangeNotifier {
  String _name = '홍길동';
  int _age = 25;
  Color _favoriteColor = Colors.blue;

  String get name => _name;
  int get age => _age;
  Color get favoriteColor => _favoriteColor;

  void changeName() {
    _name = _name == '홍길동' ? '김철수' : '홍길동';
    notifyListeners();
  }

  void changeAge() {
    _age = _age == 25 ? 30 : 25;
    notifyListeners();
  }

  void changeColor() {
    _favoriteColor = _favoriteColor == Colors.blue
        ? Colors.red
        : _favoriteColor == Colors.red
            ? Colors.green
            : Colors.blue;
    notifyListeners();
  }
}

/// Provider 사용 예시 화면
class ProviderExample extends StatelessWidget {
  const ProviderExample({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserModel(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Provider 예시'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Provider는 InheritedWidget을 기반으로 합니다',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              const Text(
                'context.watch: 모든 변경에 rebuild',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const Text(
                'context.select: 선택한 속성만 변경 시 rebuild',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              // context.watch를 사용하는 위젯 (모든 변경에 rebuild)
              const NameDisplayWithWatch(),
              const SizedBox(height: 20),
              // context.select를 사용하는 위젯 (이름만 변경 시 rebuild)
              const NameDisplayWithSelect(),
              const SizedBox(height: 20),
              // context.select를 사용하는 위젯 (나이만 변경 시 rebuild)
              const AgeDisplayWithSelect(),
              const SizedBox(height: 20),
              // context.select를 사용하는 위젯 (색상만 변경 시 rebuild)
              const ColorDisplayWithSelect(),
              const SizedBox(height: 40),
              Consumer<UserModel>(
                builder: (context, userModel, _) {
                  return Column(
                    children: [
                      ElevatedButton(
                        onPressed: userModel.changeName,
                        child: const Text('이름 변경'),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: userModel.changeAge,
                        child: const Text('나이 변경'),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: userModel.changeColor,
                        child: const Text('좋아하는 색상 변경'),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// context.watch를 사용하는 위젯
/// 모든 속성 변경에 rebuild됩니다 (InheritedWidget과 유사)
class NameDisplayWithWatch extends StatelessWidget {
  const NameDisplayWithWatch({super.key});

  @override
  Widget build(BuildContext context) {
    // context.watch는 전체 모델을 구독하므로
    // 이름/나이/색상 중 어떤 것이 변경되어도 rebuild됩니다
    final userModel = context.watch<UserModel>();
    print('🔄 NameDisplayWithWatch build() - name: ${userModel.name} (모든 속성 변경 시 rebuild됨)');
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red, width: 2),
      ),
      child: Column(
        children: [
          Text(
            '이름: ${userModel.name}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            '(context.watch 사용)',
            style: TextStyle(fontSize: 12, color: Colors.red.shade700),
          ),
        ],
      ),
    );
  }
}

/// context.select를 사용하는 위젯 (이름만 구독)
/// 이름이 변경될 때만 rebuild됩니다 (InheritedModel과 유사)
class NameDisplayWithSelect extends StatelessWidget {
  const NameDisplayWithSelect({super.key});

  @override
  Widget build(BuildContext context) {
    // context.select는 특정 속성만 선택적으로 구독하므로
    // 이름이 변경될 때만 rebuild됩니다
    final name = context.select<UserModel, String>((userModel) => userModel.name);
    print('🔄 NameDisplayWithSelect build() - name: $name (이름 변경 시에만 rebuild됨)');
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            '이름: $name',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            '(context.select 사용)',
            style: TextStyle(fontSize: 12, color: Colors.green.shade700),
          ),
        ],
      ),
    );
  }
}

/// context.select를 사용하는 위젯 (나이만 구독)
/// 나이가 변경될 때만 rebuild됩니다
class AgeDisplayWithSelect extends StatelessWidget {
  const AgeDisplayWithSelect({super.key});

  @override
  Widget build(BuildContext context) {
    // context.select는 특정 속성만 선택적으로 구독하므로
    // 나이가 변경될 때만 rebuild됩니다
    final age = context.select<UserModel, int>((userModel) => userModel.age);
    print('🔄 AgeDisplayWithSelect build() - age: $age (나이 변경 시에만 rebuild됨)');
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            '나이: $age',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            '(context.select 사용)',
            style: TextStyle(fontSize: 12, color: Colors.orange.shade700),
          ),
        ],
      ),
    );
  }
}

/// context.select를 사용하는 위젯 (색상만 구독)
/// 색상이 변경될 때만 rebuild됩니다
class ColorDisplayWithSelect extends StatelessWidget {
  const ColorDisplayWithSelect({super.key});

  @override
  Widget build(BuildContext context) {
    // context.select는 특정 속성만 선택적으로 구독하므로
    // 색상이 변경될 때만 rebuild됩니다
    final color = context.select<UserModel, Color>((userModel) => userModel.favoriteColor);
    print('🔄 ColorDisplayWithSelect build() - color: $color (색상 변경 시에만 rebuild됨)');
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        children: [
          Text(
            '좋아하는 색상: ${color.toString()}',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '(context.select 사용)',
            style: TextStyle(fontSize: 12, color: color),
          ),
        ],
      ),
    );
  }
}

