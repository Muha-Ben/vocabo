import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final bool isLoading;
  final void Function()? onTap;
  const CustomButton({
    super.key,
    required this.title,
    required this.onTap,
    required this.isLoading,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.orangeAccent,
      shape: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: BorderSide.none,
      ),
      elevation: 0,
      child: isLoading
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: 14.0),
              child: Center(child: CircularProgressIndicator()),
            )
          : InkWell(
              borderRadius: BorderRadius.circular(25),
              onTap: isLoading ? null : onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Text(
                  textAlign: TextAlign.center,
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ),
            ),
    );
  }
}
