// ignore: deprecated_member_use
import 'package:flutter/cupertino.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text('Sign Up')),
      child: Center(child: Text('Sign Up Page')),
    );
  }
}
