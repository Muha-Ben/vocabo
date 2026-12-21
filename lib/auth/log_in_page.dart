import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vocabo/components/custom_button.dart';
import 'package:vocabo/components/log_in_with.dart';
import 'package:vocabo/components/my_text_form_field.dart';

class LogInPage extends StatelessWidget {
  LogInPage({super.key});
  final _emailConteroller = TextEditingController();
  final _passwordConteroller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // log-in button tapped
  void Function()? _logIn() {
    if (_formKey.currentState!.validate()) {
      print('yes');
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // You need to put the app image here
              const SizedBox(height: 100),
              const Text(
                'Email',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              // email field
              MyTextFormField(
                hintText: 'Type your Email',
                preIcon: Icon(Icons.email),
                textFieldController: _emailConteroller,
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Please type your email';
                  }
                },
              ),
              const SizedBox(height: 10),
              const Text(
                'Password',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              // password field
              MyTextFormField(
                hintText: 'Type your password',
                preIcon: Icon(Icons.lock),
                textFieldController: _passwordConteroller,
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Please type your password';
                  }
                },
              ),
              const SizedBox(height: 4),
              // forgot passowrd
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () {},
                  child: const Text(
                    'Forgot password',
                    style: TextStyle(color: Color.fromARGB(255, 249, 155, 33)),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              CustomButton(title: 'Log-in', onTap: () => _logIn()),
              const SizedBox(height: 60),
              Center(
                child: const Text(
                  'Continue with',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 10),
              // apple and google icons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // google
                  LogInWith(
                    name: 'Google',
                    logoName: 'google.png',
                    onTap: () {},
                  ),
                  const SizedBox(
                    width: 30,
                    child: Divider(color: Color.fromARGB(255, 237, 136, 4)),
                  ),
                  // apple
                  LogInWith(name: 'Apple', logoName: 'apple.png', onTap: () {}),
                ],
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Don\'t have an account?',
                    style: TextStyle(color: Color.fromARGB(255, 122, 121, 121)),
                  ),
                  const SizedBox(width: 5),
                  // Sign-up
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {},
                    child: Text(
                      'Sign-up',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 249, 155, 33),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
