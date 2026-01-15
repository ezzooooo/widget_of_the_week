import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class MyRichTextWidget extends StatefulWidget {
  const MyRichTextWidget({super.key});

  @override
  State<MyRichTextWidget> createState() => _MyRichTextWidgetState();
}

class _MyRichTextWidgetState extends State<MyRichTextWidget> {
  late TapGestureRecognizer _tapGestureRecognizer;

  @override
  void initState() {
    super.initState();
    _tapGestureRecognizer = TapGestureRecognizer()
      ..onTap = () {
        print('tap');
      };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // textScaler
            Text.rich(
              TextSpan(
                style: TextStyle(fontSize: 20, color: Colors.black),
                children: [
                  TextSpan(text: 'abcde'),
                  TextSpan(
                    text: '(링크 연결111afafasd)',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.blue,
                      fontFamily: 'Pretendard',
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: _tapGestureRecognizer,
                  ),
                  TextSpan(text: 'ghij'),
                ],
              ),
            ),
            RichText(
              textScaler: TextScaler.linear(2),
              // 설정해놓은 ThemeData의 영향을 안받음 !
              text: TextSpan(
                style: TextStyle(fontSize: 20, color: Colors.black),
                children: [
                  TextSpan(text: 'abcde'),
                  TextSpan(
                    text: 'f',
                    style: TextStyle(
                      fontSize: 60,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                    recognizer: _tapGestureRecognizer,
                  ),
                  TextSpan(text: 'ghij'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
