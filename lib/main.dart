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

// import 'package:vocabo/homepage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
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
      title: 'Flutter Demo',
      routes: {
        '/homepage': (_) => const Homepage(),
        '/log-in': (_) => const LogInPage(),
        '/sign-up': (_) => const SignUpPage(),
        '/verify-email': (context) => const VerifyEmailPage(),
      },
      home: _startPage(),
    );
  }
}
