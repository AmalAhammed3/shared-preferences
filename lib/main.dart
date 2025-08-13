import 'package:flutter/material.dart';
//import 'package:shared_preferences/storing_int.dart';
import 'package:shared_preferences/storing_string.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:StoringString() ,
      debugShowCheckedModeBanner: false,
    );
  }
}
