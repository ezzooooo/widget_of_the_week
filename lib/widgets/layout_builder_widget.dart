import 'package:flutter/material.dart';

class MyLayoutBuilderWidget extends StatelessWidget {
  const MyLayoutBuilderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width; // ==

    // return GridView.builder(
    //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //     crossAxisCount: Responsive.isDesktop(context)
    //         ? 6
    //         : Responsive.isTablet(context)
    //         ? 4
    //         : 2,
    //     mainAxisSpacing: 12,
    //     crossAxisSpacing: 12,
    //     childAspectRatio: width > 320 ? 1.5 : 1,
    //     mainAxisExtent: 200,
    //   ),
    //   itemBuilder: (context, index) =>
    //       Image.asset('assets/images/test.png', fit: BoxFit.cover),
    // );

    // LayoutBuilder 사용 예제
    //
    // ⚠️ 중요: Container의 width/height만으로는 자식의 constraints가 제한되지 않습니다!
    // Container는 부모의 constraints를 그대로 자식에게 전달합니다.
    //
    // ❌ 잘못된 예제 (현재 코드):
    //   Container(
    //     width: 500,
    //     height: 500,
    //     child: LayoutBuilder(...) // constraints는 부모의 크기를 받음!
    //   )
    //
    // 📚 Flutter의 Constraints 전달 시스템:
    //
    // Flutter의 레이아웃 시스템은 constraints를 부모에서 자식으로 전달합니다.
    //
    // 실제 동작 흐름:
    // MaterialApp(home: Center(child: SizedBox(width: 500, height: 500)))
    //   → MaterialApp이 화면 크기로 bounded constraints 제공 (예: 800x600)
    //   → Center가 그 constraints를 받음 (800x600)
    //   → Center가 자식(SizedBox)에게 그 constraints를 전달 (800x600)
    //   → SizedBox는 부모의 constraints(800x600)를 받아서
    //      그 안에서 자신의 크기(500x500)를 결정
    //   → SizedBox의 자식(LayoutBuilder)은 SizedBox의 크기(500x500)를 constraints로 받음
    //
    // 📚 Center 위젯의 실제 동작:
    //
    // Center의 역할:
    // 1. 부모의 constraints를 받습니다
    // 2. 자식을 중앙에 배치합니다 (위치만 조정)
    // 3. 부모의 constraints를 그대로 자식에게 전달합니다
    //
    // ⚠️ 중요: Center 위젯 자체는 constraints를 제한하지 않습니다!
    // Center는 단지 constraints를 전달하고 자식을 중앙에 배치할 뿐입니다.
    //
    // 그렇다면 왜 Center + SizedBox 조합이 작동할까요?
    //
    // - MaterialApp도 화면 크기로 bounded constraints를 제공합니다
    // - Center는 그 bounded constraints를 받아서 자식에게 전달합니다
    // - SizedBox는 부모(Center)의 bounded constraints를 받아서
    //   그 안에서 자신의 크기를 결정할 수 있습니다
    //
    // Scaffold의 역할:
    // - Scaffold는 Material Design의 구조(앱바, 바텀바 등)를 제공합니다
    // - Scaffold도 bounded constraints를 제공하지만, MaterialApp도 제공합니다
    // - Scaffold 없이도 Center + SizedBox 조합은 작동합니다!
    //
    // 결론:
    // - Center는 constraints를 제한하지 않고, 단지 전달만 합니다
    // - MaterialApp과 Scaffold 모두 bounded constraints를 제공합니다
    // - Center는 자식을 중앙에 배치하는 역할만 합니다
    //
    // ✅ 올바른 사용 방법:
    //
    // 방법 1: SizedBox 사용 (부모가 bounded constraints를 제공하면 작동)
    return SizedBox(
      width: 500,
      height: 500,
      child: LayoutBuilder(
        builder: (context, constraints) {
          print('width: $width');
          print('constraints.maxWidth: ${constraints.maxWidth}');
          print('constraints.maxHeight: ${constraints.maxHeight}');

          if (constraints.maxWidth < 600) {
            return const MobileLayout();
          }
          if (constraints.maxWidth < 1200) {
            return const TabletLayout();
          } else {
            return const DesktopLayout();
          }
        },
      ),
    );
  }
}

class MobileLayout extends StatelessWidget {
  const MobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(color: Colors.red);
  }
}

class TabletLayout extends StatelessWidget {
  const TabletLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(color: Colors.red)),
        Expanded(child: Container(color: Colors.blue)),
      ],
    );
  }
}

class DesktopLayout extends StatelessWidget {
  const DesktopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(color: Colors.red)),
        Expanded(child: Container(color: Colors.blue)),
        Expanded(child: Container(color: Colors.green)),
      ],
    );
  }
}
