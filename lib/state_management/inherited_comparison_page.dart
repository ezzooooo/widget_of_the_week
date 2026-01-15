import 'package:flutter/material.dart';
import 'package:widget_of_the_week/state_management/inherited_model_example.dart';
import 'package:widget_of_the_week/state_management/inherited_widget_example.dart';
// import 'package:widget_of_the_week/state_management/provider_example.dart';
import 'package:widget_of_the_week/state_management/provider_real_code_explanation.dart';
import 'package:widget_of_the_week/state_management/provider_select_explanation.dart';

/// InheritedWidget과 InheritedModel 비교 페이지
class InheritedComparisonPage extends StatelessWidget {
  const InheritedComparisonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('InheritedWidget vs InheritedModel')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '두 위젯의 차이점을 비교해보세요',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              Card(
                margin: const EdgeInsets.all(16),
                child: ListTile(
                  title: const Text('InheritedWidget 예시'),
                  subtitle: const Text('데이터 변경 시 모든 하위 위젯이 rebuild됩니다'),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const InheritedWidgetExample(),
                      ),
                    );
                  },
                ),
              ),
              Card(
                margin: const EdgeInsets.all(16),
                child: ListTile(
                  title: const Text('InheritedModel 예시'),
                  subtitle: const Text(
                    '특정 aspect만 구독하면 해당 aspect 변경 시에만 rebuild됩니다',
                  ),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const InheritedModelExample(),
                      ),
                    );
                  },
                ),
              ),
              // Card(
              //   margin: const EdgeInsets.all(16),
              //   child: ListTile(
              //     title: const Text('Provider 예시'),
              //     subtitle: const Text('context.watch vs context.select 비교'),
              //     trailing: const Icon(Icons.arrow_forward),
              //     onTap: () {
              //       Navigator.push(
              //         context,
              //         MaterialPageRoute(
              //           builder: (context) => const ProviderExample(),
              //         ),
              //       );
              //     },
              //   ),
              // ),
              Card(
                margin: const EdgeInsets.all(16),
                child: ListTile(
                  title: const Text('Provider의 context.select 작동 방식'),
                  subtitle: const Text('InheritedModel 없이 어떻게 작동하는가?'),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProviderSelectExplanation(),
                      ),
                    );
                  },
                ),
              ),
              Card(
                margin: const EdgeInsets.all(16),
                child: ListTile(
                  title: const Text('Provider의 실제 코드 위치'),
                  subtitle: const Text('실제 구현이 어디에 있는지 확인'),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const ProviderRealCodeExplanation(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 40),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '주요 차이점:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text('• InheritedWidget: 모든 하위 위젯이 rebuild'),
                    Text('• InheritedModel: aspect별로 선택적 rebuild 가능'),
                    Text('• Provider: InheritedWidget 기반'),
                    Text(
                      '  - context.watch: 모든 변경에 rebuild (InheritedWidget과 유사)',
                    ),
                    Text('  - context.select: 값 비교 방식으로 선택적 rebuild'),
                    Text(
                      '    (InheritedModel과 유사하지만 구현 방식이 다름)',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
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
