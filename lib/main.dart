import 'package:flutter/material.dart';
import 'clock.dart';

void main() => runApp(const ConcentrateTimer());

class ConcentrateTimer extends StatelessWidget {
  const ConcentrateTimer({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Timer',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Home(),
    );
  }
}
