// ignore_for_file: unnecessary_import, deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyFab extends StatelessWidget {
  final void Function()? fabPressed;
  const MyFab({super.key, required this.fabPressed});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: CircleBorder(),
      backgroundColor: const Color.fromARGB(255, 241, 174, 174),
      onPressed: fabPressed,
      elevation: 0,
      child: Icon(Icons.logout, color: Colors.black),
    );
  }
}
