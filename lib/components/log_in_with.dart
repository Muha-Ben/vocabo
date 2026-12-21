import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class LogInWith extends StatelessWidget {
  final String name;
  final String logoName;
  final void Function()? onTap;
  const LogInWith({
    super.key,
    required this.name,
    required this.logoName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 243, 213, 173),
      elevation: 0,
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              CircleAvatar(
                maxRadius: 10,
                backgroundColor: const Color.fromARGB(255, 243, 213, 173),
                backgroundImage: AssetImage('images/$logoName'),
              ),
              const SizedBox(width: 6),
              Text(name, style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
