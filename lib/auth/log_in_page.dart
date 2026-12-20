// ignore: deprecated_member_use
import 'package:flutter/cupertino.dart';

class LogInPage extends StatelessWidget {
  const LogInPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text('Log In')),
      child: Center(child: Text('Log In Page')),
    );
  }
}
