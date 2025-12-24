import 'package:flutter/material.dart';

/// Provider의 실제 구현 코드 설명
///
/// Provider의 context.select는 실제로 Selector 위젯을 사용합니다.
/// 핵심 코드는 selector.dart의 _Selector0State 클래스에 있습니다.
///
/// 실제 Provider 코드 (selector.dart):
/// ```dart
/// class _Selector0State<T> extends SingleChildState<Selector0<T>> {
///   T? value;
///   Widget? cache;  // 이전 위젯을 캐시합니다
///   Widget? oldWidget;
///
///   @override
///   Widget buildWithChild(BuildContext context, Widget? child) {
///     final selected = widget.selector(context);  // 선택자 함수로 값 추출
///
///     // 값 비교: DeepCollectionEquality를 사용하거나 shouldRebuild 콜백 사용
///     final shouldInvalidateCache = oldWidget != widget ||
///         (widget._shouldRebuild != null &&
///             widget._shouldRebuild!(value as T, selected)) ||
///         (widget._shouldRebuild == null &&
///             !const DeepCollectionEquality().equals(value, selected));
///
///     if (shouldInvalidateCache) {
///       // 값이 변경되었으면 캐시를 무효화하고 새 위젯 생성
///       value = selected;
///       oldWidget = widget;
///       cache = Builder(
///         builder: (context) => widget.builder(context, selected, child),
///       );
///     }
///     return cache!;  // 값이 같으면 이전 위젯(cache)을 재사용
///   }
/// }
/// ```
///
/// 핵심 포인트:
/// 1. buildWithChild는 InheritedWidget이 변경되면 호출됩니다
/// 2. 하지만 값이 같으면 cache를 재사용하여 실제 위젯 트리 재구성을 스킵합니다
/// 3. DeepCollectionEquality를 사용하여 값 비교 (컬렉션도 비교 가능)
///
/// context.select는 내부적으로 이 Selector 위젯을 생성합니다.

/// Provider의 실제 구현과 유사한 방식으로 작성한 예시
class ProviderRealCodeExplanation extends StatelessWidget {
  const ProviderRealCodeExplanation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Provider의 실제 코드 위치'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Provider의 context.select 실제 구현 위치:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              '파일: lib/src/selector.dart',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('클래스: _Selector0State<T>'),
            SizedBox(height: 10),
            Text('메소드: buildWithChild()'),
            SizedBox(height: 20),
            Text(
              '핵심 구현:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('1. buildWithChild()는 InheritedWidget이 변경되면 호출됨'),
            Text('2. 선택자 함수로 현재 값을 추출'),
            Text('3. DeepCollectionEquality로 이전 값과 비교'),
            Text('4. 값이 같으면 cache(이전 위젯)를 재사용'),
            Text('5. 값이 다르면 새 위젯을 생성하고 cache에 저장'),
            SizedBox(height: 20),
            Text(
              '중요한 차이점:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('• InheritedModel: updateShouldNotifyDependent에서'),
            Text('  aspect별로 rebuild 여부를 결정 (build 자체가 호출 안될 수 있음)'),
            SizedBox(height: 10),
            Text('• Provider의 context.select: buildWithChild는 호출되지만,'),
            Text('  값 비교로 cache를 재사용하여 위젯 트리 재구성을 스킵'),
            SizedBox(height: 20),
            Text(
              '실제 코드 확인 방법:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('flutter pub cache list | grep provider'),
            Text('로 패키지 위치를 찾고,'),
            Text('해당 위치의 lib/src/selector.dart 파일을 확인하세요.'),
          ],
        ),
      ),
    );
  }
}

