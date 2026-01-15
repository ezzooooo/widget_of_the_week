import 'dart:async';

import 'package:flutter/material.dart';

class MyAlignWidget extends StatefulWidget {
  const MyAlignWidget({super.key, required this.title});

  final String title;

  @override
  State<MyAlignWidget> createState() => _MyAlignWidgetState();
}

class _MyAlignWidgetState extends State<MyAlignWidget> {
  int _currentIndex = 0;
  final List<Curve> _curveList = [
    Curves.easeIn,
    Curves.easeIn,
    Curves.easeOut,
    Curves.easeIn,
    Curves.easeOut,
    Curves.easeIn,
    Curves.easeOut,
    Curves.easeIn,
    Curves.easeOut,
  ];
  final List<double> _topList = [0, 500, 250, 500, 375, 500, 440, 500];
  final List<double> _leftList = [0, 100, 175, 235, 275, 305, 325, 340];

  final Tween<double> _topTween = Tween<double>(begin: 0, end: 500);

  @override
  void initState() {
    Timer.periodic(const Duration(milliseconds: 200), (timer) {
      if (_currentIndex == _topList.length - 1) {
        timer.cancel();
        return;
      }

      setState(() {
        _currentIndex = (_currentIndex + 1) % _topList.length;
      });
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 600,
          height: 600,
          child: Stack(
            children: [
              // Positioned.fill(
              //   child: Image.asset('assets/images/test.png', fit: BoxFit.cover),
              // ),
              // AnimatedAlign(
              //   duration: Duration(seconds: 1),
              //   alignment:
              //       _alignmentList[(_currentAlignmentIndex %
              //           _alignmentList.length)],
              //   child: Container(width: 100, height: 100, color: Colors.blue),
              // ),
              // AnimatedAlign(
              //   duration: Duration(seconds: 1),
              //   alignment:
              //       _alignmentList[(_currentAlignmentIndex + 1) %
              //           _alignmentList.length],
              //   child: Container(width: 100, height: 100, color: Colors.red),
              // ),
              // AnimatedAlign(
              //   duration: Duration(seconds: 1),
              //   alignment:
              //       _alignmentList[(_currentAlignmentIndex + 2) %
              //           _alignmentList.length],
              //   child: Container(width: 100, height: 100, color: Colors.yellow),
              // ),
              // AnimatedAlign(
              //   duration: Duration(seconds: 1),
              //   alignment:
              //       _alignmentList[(_currentAlignmentIndex + 3) %
              //           _alignmentList.length],
              //   child: Container(width: 100, height: 100, color: Colors.yellow),
              // ),
              // AnimatedAlign(
              //   duration: Duration(seconds: 1),
              //   alignment:
              //       _alignmentList[(_currentAlignmentIndex + 4) %
              //           _alignmentList.length],
              //   child: Container(width: 100, height: 100, color: Colors.blue),
              // ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                top: _topList[_currentIndex],
                left: _leftList[_currentIndex],
                curve: _curveList[_currentIndex],
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class MyAlignWidget extends StatefulWidget {
//   const MyAlignWidget({super.key});

//   @override
//   State<MyAlignWidget> createState() => _MyAlignWidgetState();
// }

// class _MyAlignWidgetState extends State<MyAlignWidget>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;

//   // 공의 위치
//   double _ballY = 200; // 시작 높이
//   double _ballX = 0; // 왼쪽에서 시작

//   // 물리 시뮬레이션 변수
//   double _velocityY = -8; // 초기 위쪽 속도 (던지는 힘)
//   double _velocityX = 2; // 오른쪽으로 던지는 수평 속도
//   final double _gravity = 0.4; // 중력
//   final double _damping = 0.65; // 감쇠 (튀어오를 때마다 높이 감소)
//   final double _groundLevel = 450; // 바닥 위치
//   final double _friction = 0.98; // 수평 마찰력

//   @override
//   void initState() {
//     super.initState();

//     _controller = AnimationController(
//       duration: Duration(milliseconds: 16), // ~60 FPS
//       vsync: this,
//     )..repeat();

//     _controller.addListener(() {
//       setState(() {
//         // 중력 적용
//         _velocityY += _gravity;

//         // 위치 업데이트
//         _ballY += _velocityY;
//         _ballX += _velocityX;

//         // 바닥과 충돌 체크
//         if (_ballY >= _groundLevel) {
//           _ballY = _groundLevel;
//           _velocityY = -_velocityY * _damping; // 반대 방향으로 튀어오름 + 감쇠
//           _velocityX = _velocityX * _friction; // 바닥에 닿을 때 수평 마찰

//           // 속도가 너무 작으면 멈춤
//           if (_velocityY.abs() < 0.5) {
//             _velocityY = 0;
//             if (_velocityX.abs() < 0.1) {
//               _velocityX = 0;
//               _controller.stop();
//             }
//           }
//         }

//         // 오른쪽 벽에 도달하면 멈춤
//         if (_ballX >= 500) {
//           _ballX = 500;
//           _velocityX = 0;
//           if (_ballY >= _groundLevel && _velocityY.abs() < 0.5) {
//             _controller.stop();
//           }
//         }
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: SizedBox(
//           width: 600,
//           height: 600,
//           child: Stack(
//             children: [
//               // 바닥 라인 (시각적 참고용)
//               Positioned(
//                 bottom: 50,
//                 left: 0,
//                 right: 0,
//                 child: Container(
//                   height: 2,
//                   color: Colors.grey.withOpacity(0.3),
//                 ),
//               ),
//               // 공
//               Positioned(
//                 top: _ballY,
//                 left: _ballX,
//                 child: Container(
//                   width: 100,
//                   height: 100,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: Colors.green,
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black26,
//                         blurRadius: 10,
//                         offset: Offset(0, 5),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//       // 다시 던지기 버튼
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           setState(() {
//             // 초기화하고 다시 시작
//             _ballY = 200;
//             _ballX = 0;
//             _velocityY = -8;
//             _velocityX = 5;
//             _controller.repeat();
//           });
//         },
//         child: Icon(Icons.replay),
//       ),
//     );
//   }
// }
