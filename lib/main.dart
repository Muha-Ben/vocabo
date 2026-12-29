// ignore_for_file: deprecated_member_use, unnecessary_import
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:vocabo/auth/log_in_page.dart';
import 'package:vocabo/auth/sign_up_page.dart';
import 'package:vocabo/auth/verify_email_page.dart';
import 'package:vocabo/firebase_options.dart';
import 'package:vocabo/homepage.dart';
import 'package:google_sign_in/google_sign_in.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize(); // السطر الجديد
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Widget _startPage() {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return const LogInPage(); // لا توجد جلسة
    if (!user.emailVerified) return const VerifyEmailPage(); // لم يكمل التحقق
    return const Homepage(); // حساب مفعّل
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 247, 234, 217),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.orangeAccent,
          centerTitle: true,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.orangeAccent,
          indicatorColor: const Color.fromARGB(255, 247, 234, 217),
          labelTextStyle: WidgetStatePropertyAll(
            TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          iconTheme: WidgetStatePropertyAll(IconThemeData(color: Colors.black)),
        ),
      ),
      routes: {
        '/homepage': (_) => const Homepage(),
        '/log-in': (_) => const LogInPage(),
        '/sign-up': (_) => const SignUpPage(),
        '/verify-email': (context) => const VerifyEmailPage(),
      },
      home: Homepage(),
      //  _startPage(),
    );
  }
}
// FF:A0:14:1B:40:1E:84:B8:27:76:24:8E:3B:43:C8:8E:6C:F3:4A:92:A2:EC:71:7E:C4:83:CC:1C:57:CB:AB:30
