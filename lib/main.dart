import 'package:flutter/material.dart';
import 'drill/drill.dart';
import 'drill/drill_payment_method.dart';
import 'assesmen/assesmen.dart';

void main() {
  runApp(const DrillApp());
}

class DrillApp extends StatelessWidget {
  const DrillApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DrillPage(),
    );
  }
}
