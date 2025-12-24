import 'package:flutter/material.dart';

/// Provider의 context.select가 작동하는 방식을 설명하는 예시
///
/// Provider는 InheritedModel을 사용하지 않고도 선택적 업데이트를 구현합니다.
///
/// 1. InheritedModel: aspect를 미리 정의하고, updateShouldNotifyDependent에서
///    aspect별로 rebuild 여부를 결정합니다. (InheritedWidget 레벨에서 처리)
///
/// 2. Provider의 context.select:
///    - InheritedWidget이 변경되면 build 메소드가 호출됩니다
///    - 하지만 선택자 함수로 값을 추출하고, 이전 값과 비교합니다
///    - 값이 같으면 이전 위젯을 재사용하여 실제 위젯 트리 재구성을 스킵합니다
///    - 값이 다르면 실제로 위젯 트리를 재구성합니다
///    (StatefulWidget + 값 비교 + 위젯 캐싱)

/// 사용자 정보 모델
class UserModel {
  final String name;
  final int age;
  final Color favoriteColor;

  UserModel({
    required this.name,
    required this.age,
    required this.favoriteColor,
  });

  UserModel copyWith({String? name, int? age, Color? favoriteColor}) {
    return UserModel(
      name: name ?? this.name,
      age: age ?? this.age,
      favoriteColor: favoriteColor ?? this.favoriteColor,
    );
  }
}

/// Provider의 context.select를 직접 구현한 예시
/// InheritedWidget을 사용하되, 값을 비교해서 선택적 업데이트를 구현합니다
class SelectableInheritedWidget extends InheritedWidget {
  final UserModel userModel;

  const SelectableInheritedWidget({
    super.key,
    required this.userModel,
    required super.child,
  });

  static SelectableInheritedWidget? of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<SelectableInheritedWidget>();
  }

  /// Provider의 context.select와 유사한 메서드
  /// 선택자 함수로 값을 추출하고, 이전 값과 비교합니다
  static T select<T>(BuildContext context, T Function(UserModel) selector) {
    final inherited = of(context);
    if (inherited == null) {
      throw Exception('SelectableInheritedWidget not found');
    }

    // 선택자 함수로 값을 추출
    final selectedValue = selector(inherited.userModel);

    // 이전 값을 저장하고 비교하는 것은 StatefulWidget에서 처리됩니다
    // 여기서는 단순히 값을 반환합니다
    return selectedValue;
  }

  @override
  bool updateShouldNotify(SelectableInheritedWidget oldWidget) {
    return userModel.name != oldWidget.userModel.name ||
        userModel.age != oldWidget.userModel.age ||
        userModel.favoriteColor != oldWidget.userModel.favoriteColor;
  }
}

/// context.select를 사용하는 위젯
/// 내부적으로 StatefulWidget을 사용해서 이전 값을 저장하고 비교합니다
///
/// 실제 Provider의 Selector 위젯과 유사한 방식으로 작동합니다:
/// 1. InheritedWidget이 변경되면 build 메소드가 호출됩니다
/// 2. 하지만 shouldRebuild를 통해 값을 비교합니다
/// 3. 값이 같으면 실제 위젯 트리 재구성을 스킵합니다
class SelectableWidget<T> extends StatefulWidget {
  final T Function(UserModel) selector;
  final Widget Function(BuildContext context, T value) builder;

  const SelectableWidget({
    super.key,
    required this.selector,
    required this.builder,
  });

  @override
  State<SelectableWidget<T>> createState() => _SelectableWidgetState<T>();
}

class _SelectableWidgetState<T> extends State<SelectableWidget<T>> {
  T? _previousValue;
  Widget? _cachedWidget;

  @override
  Widget build(BuildContext context) {
    final inherited = SelectableInheritedWidget.of(context);
    if (inherited == null) {
      return const SizedBox.shrink();
    }

    // 선택자 함수로 현재 값을 추출
    final currentValue = widget.selector(inherited.userModel);

    // 이전 값과 비교
    if (_previousValue != null && _previousValue == currentValue) {
      // 값이 같으면 이전 위젯을 재사용 (실제 위젯 트리 재구성 스킵)
      print('⏭️ build() 호출됨, 하지만 값이 같아서 이전 위젯 재사용: $currentValue');
      return _cachedWidget!;
    }

    // 값이 다르거나 첫 빌드인 경우 - 실제로 위젯 트리를 재구성
    print('✅ build() 호출됨, 값이 변경되어 위젯 트리 재구성: $_previousValue -> $currentValue');
    _previousValue = currentValue;
    _cachedWidget = widget.builder(context, currentValue);

    return _cachedWidget!;
  }
}

/// Provider의 context.select 작동 방식 설명 화면
class ProviderSelectExplanation extends StatefulWidget {
  const ProviderSelectExplanation({super.key});

  @override
  State<ProviderSelectExplanation> createState() =>
      _ProviderSelectExplanationState();
}

class _ProviderSelectExplanationState extends State<ProviderSelectExplanation> {
  UserModel _userModel = UserModel(
    name: '홍길동',
    age: 25,
    favoriteColor: Colors.blue,
  );

  void _changeName() {
    setState(() {
      _userModel = _userModel.copyWith(
        name: _userModel.name == '홍길동' ? '김철수' : '홍길동',
      );
    });
  }

  void _changeAge() {
    setState(() {
      _userModel = _userModel.copyWith(age: _userModel.age == 25 ? 30 : 25);
    });
  }

  void _changeColor() {
    setState(() {
      _userModel = _userModel.copyWith(
        favoriteColor: _userModel.favoriteColor == Colors.blue
            ? Colors.red
            : _userModel.favoriteColor == Colors.red
            ? Colors.green
            : Colors.blue,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SelectableInheritedWidget(
      userModel: _userModel,
      child: Scaffold(
        appBar: AppBar(title: const Text('Provider의 context.select 작동 방식')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Provider의 context.select는 InheritedModel을 사용하지 않습니다.\n'
                  '대신 값을 비교해서 같으면 rebuild를 하지 않습니다.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 40),
              // 이름만 선택하는 위젯
              SelectableWidget<String>(
                selector: (model) => model.name,
                builder: (context, name) {
                  print('🔄 NameDisplay build() - name: $name');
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
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '(값 비교 방식)',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              // 나이만 선택하는 위젯
              SelectableWidget<int>(
                selector: (model) => model.age,
                builder: (context, age) {
                  print('🔄 AgeDisplay build() - age: $age');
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
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '(값 비교 방식)',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.orange.shade700,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              // 색상만 선택하는 위젯
              SelectableWidget<Color>(
                selector: (model) => model.favoriteColor,
                builder: (context, color) {
                  print('🔄 ColorDisplay build() - color: $color');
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
                          '(값 비교 방식)',
                          style: TextStyle(fontSize: 12, color: color),
                        ),
                      ],
                    ),
                  );
                },
              ),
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
              const SizedBox(height: 40),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '핵심 차이점:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text('• InheritedModel: aspect를 미리 정의하고,'),
                    Text('  updateShouldNotifyDependent에서 aspect별로 판단'),
                    Text('  (InheritedWidget 레벨에서 처리)'),
                    SizedBox(height: 10),
                    Text('• Provider의 context.select:'),
                    Text('  - build() 메소드는 호출됨 (InheritedWidget 변경 시)'),
                    Text('  - 하지만 값이 같으면 이전 위젯 재사용'),
                    Text('  - 실제 위젯 트리 재구성은 스킵됨'),
                    Text('  (StatefulWidget + 값 비교 + 위젯 캐싱)'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
