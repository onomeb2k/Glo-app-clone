import 'package:flutter/material.dart';

import 'login_screen.dart';

void main() {
  runApp(GloCloneApp());
}

class GloCloneApp extends StatelessWidget {
  const GloCloneApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}