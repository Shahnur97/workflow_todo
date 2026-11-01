import 'package:flutter/material.dart';

void main() {
  runApp(const WorkFlow());
}

class WorkFlow extends StatelessWidget {
  const WorkFlow({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
    );
  }
}