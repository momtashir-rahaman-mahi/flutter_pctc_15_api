import 'package:flutter/material.dart';

import 'api_class.dart';

class myapp extends StatefulWidget {
  const myapp({super.key});

  @override
  State<myapp> createState() => _myappState();
}

class _myappState extends State<myapp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "API CLASS",
        home:  api_lesson(),
      //home: ApiLesson(), using for shimmer
    );
  }
}
