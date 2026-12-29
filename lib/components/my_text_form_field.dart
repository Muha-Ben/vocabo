// ignore: deprecated_member_use
import 'package:flutter/material.dart';
// ignore: unnecessary_import
import 'package:flutter/widgets.dart';

class MyTextFormField extends StatelessWidget {
  final String hintText;
  final TextEditingController textFieldController;
  final Widget? preIcon;
  final Widget? sufIcon;
  final bool isObscure;
  final String? Function(String? value)? validator;
  const MyTextFormField({
    super.key,
    required this.hintText,
    required this.textFieldController,
    required this.validator,
    this.preIcon,
    this.isObscure = false,
    this.sufIcon,
  });
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: 3,
      minLines: 1,
      validator: validator,
      obscureText: isObscure,
      controller: textFieldController,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.only(left: 10),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.green),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey[600]),
        prefixIcon: preIcon,
        prefixIconColor: Colors.grey[600],
        suffixIcon: sufIcon,
        suffixIconColor: Colors.grey[600],
      ),
    );
  }
}
