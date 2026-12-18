// ignore_for_file: deprecated_member_use, unnecessary_import
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:vocabo/homepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        // colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 246, 6, 6)),
        scaffoldBackgroundColor: const Color.fromARGB(255, 246, 198, 198),
      ),
      home: const Homepage(),
    );
  }
}
