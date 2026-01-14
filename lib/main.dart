import 'package:aurora_challenge/image/image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SemanticsBinding.instance.ensureSemantics();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aurora Challenge',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const ImageScreen(),
    );
  }
}
