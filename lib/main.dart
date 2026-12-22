// ignore_for_file: deprecated_member_use, unnecessary_import
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:vocabo/auth/log_in_page.dart';
import 'package:vocabo/auth/sign_up_page.dart';
import 'package:vocabo/firebase_options.dart';
import 'package:vocabo/homepage.dart';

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
      routes: {
        '/homepage': (_) => const Homepage(),
        '/log-in': (_) => const LogInPage(),
        '/sign-up': (_) => const SignUpPage(),
      },
      home: LogInPage(),
    );
  }
}
