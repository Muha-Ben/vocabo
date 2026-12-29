// ignore_for_file: unnecessary_import, deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyFab extends StatelessWidget {
  final void Function()? fabPressed;
  final IconData icon;
  const MyFab({super.key, required this.fabPressed, required this.icon});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: CircleBorder(),
      backgroundColor: Colors.orangeAccent,
      onPressed: fabPressed,
      elevation: 0,
      child: Icon(icon, color: Colors.black),
    );
  }
}
