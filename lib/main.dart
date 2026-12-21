// ignore_for_file: deprecated_member_use, unnecessary_import
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:vocabo/auth/log_in_page.dart';
import 'package:vocabo/firebase_options.dart';

// import 'package:vocabo/homepage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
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
      themeMode: ThemeMode.dark,
      theme: ThemeData(
        // colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 246, 6, 6)),
        // scaffoldBackgroundColor: const Color.fromARGB(255, 246, 198, 198),
      ),
      home: LogInPage(),
    );
  }
}
