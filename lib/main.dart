import 'package:flutter/material.dart';
import 'widget_tree.dart';

void main() {
  runApp(const Reddit());
}

class Reddit extends StatelessWidget {
  const Reddit({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
      home: const WidgetTree(),
    );
  }
}
