import 'package:basketball_counter_app/cubit/pointcounterscreen.dart';
import 'package:flutter/material.dart';

void main() {
  // sqfliteFfiInit();
  // databaseFactory=databaseFactoryFfi;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PointsCounter(),
      debugShowCheckedModeBanner: false,
    );
  }
}
