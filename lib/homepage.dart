// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:vocabo/auth/auth_widgets.dart';
import 'package:vocabo/components/my_fab.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: MyFab(
        fabPressed: () {
          signOut();
          Navigator.of(context)
              .pushNamedAndRemoveUntil('/log-in', (route) => false);
        },
      ),
    );
  }
}
