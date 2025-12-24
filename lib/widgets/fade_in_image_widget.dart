import 'dart:collection';

import 'package:flutter/material.dart';

class MyFadeInImageWidget extends StatefulWidget {
  const MyFadeInImageWidget({super.key, required this.index});

  final int index;

  @override
  State<MyFadeInImageWidget> createState() => _MyFadeInImageWidgetState();
}

class _MyFadeInImageWidgetState extends State<MyFadeInImageWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FadeInImage.assetNetwork(
          placeholder: 'assets/images/test.json',
          bundle: DefaultAssetBundle.of(context),
          image: 'https://picsum.photos/300/300?v=${widget.index}',
          fadeOutDuration: Duration(seconds: 2),
          fadeInDuration: Duration(seconds: 5),
        ),
      ),
    );
  }
}

class StudentDto {
  final String name;
  final int score;
  final String birth;

  StudentDto({required this.name, required this.score, required this.birth});
}

// 클린아키텍쳐 적용
// 디자인패턴 적용
// 오버엔지니어링 -> 개발속도가 늦어지게 됩니다.

class StudentMapper {
  static StudentEntity fromDto(StudentDto dto) {
    final age = DateTime.now().year - DateTime.parse(dto.birth).year;

    return StudentEntity(name: dto.name, score: dto.score, age: age);
  }
}

class StudentEntity {
  final String name;
  final int score;
  final int age;

  StudentEntity({required this.name, required this.score, required this.age});
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final student = StudentEntity(name: '이주원', score: 100, age: 20);

    return Column(
      children: [
        Text(student.name),
        Text(student.score.toString()),
        Text(student.age.toString()),
      ],
    );
  }
}

mixin Moveable {
  void move(int speed, String moveType) {}
}

mixin Flyable {
  void fly(int speed) {
    print('flying at $speed km/h');
  }
}

mixin class Swimable {
  void swim(int speed) {
    print('swimming at $speed km/h');
  }
}

class Dog with Flyable, Swimable {
  void move(int speed, String moveType) {
    if (moveType == 'fly') {
      fly(speed);
    } else if (moveType == 'swim') {
      swim(speed);
    }
  }
}
