import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vocabo/auth/auth_widgets.dart';
// import 'package:vocabo/auth/auth_widgets.dart';
import 'package:vocabo/components/custom_button.dart';
import 'package:vocabo/components/log_in_with.dart';
import 'package:vocabo/components/my_text_form_field.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<SignUpPage> {
  final _emailController = TextEditingController();

  final _passwordController = TextEditingController();
  final _confermPasswordController = TextEditingController();
  final _userNameController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool _isLoading = false;
  bool passwordObscure = false;
  bool confermobscure = false;
  @override
  void dispose() {
    _emailController.dispose();
    _userNameController.dispose();
    _passwordController.dispose();
    _confermPasswordController.dispose();

    super.dispose();
  }

  Future<void> _onSignUpPressed() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final result = await signUpWithEmail(
      email: _emailController.text.trim(),
      password: _passwordController.text,
      displayName: _userNameController.text,
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (result.isSuccess) {
      Navigator.pushReplacementNamed(context, '/verify-email');
    } else {
      _showMessage(result.errorMessage!);
    }
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  // appel tapped
  void _showAppleAlert() {
    showDialog(
      useSafeArea: true,
      context: context,
      builder: (builder) => AlertDialog(
        backgroundColor: const Color.fromARGB(255, 247, 231, 210),
        content: Text('This feature is comming soon 😊'),
      ),
    );
  }

  // google login method
  Future<void> _onGooglePressed() async {
    setState(() => _isLoading = true);

    final result = await signInWithGoogle();

    if (!mounted) return;
    setState(() => _isLoading = false);

    // أغلق المستخدم شاشة الاختيار: لا نفعل شيئاً ولا نعرض خطأ
    if (result.isCancelled) return;

    if (result.isSuccess) {
      // حساب Google موثّق أصلاً، فنذهب للرئيسية مباشرة
      Navigator.pushReplacementNamed(context, '/homepage');
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(result.errorMessage!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          key: _formKey,
          child: ListView(
            children: [
              // You need to put the app image here
              const SizedBox(height: 100),
              const Text(
                'UerName',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              // username field
              MyTextFormField(
                hintText: 'Type your Username',
                preIcon: Icon(Icons.person),
                textFieldController: _userNameController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please fill out this field.';
                  }
                  if (RegExp(r'\d').hasMatch(value.trim())) {
                    return 'Username can\'t contain numbers';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              const Text(
                'Email',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              // email field
              MyTextFormField(
                hintText: 'Type your Email',
                preIcon: Icon(Icons.email),
                textFieldController: _emailController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please fill out this field.';
                  }
                  return null;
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
                textFieldController: _passwordController,
                isObscure: passwordObscure,
                sufIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      passwordObscure = !passwordObscure;
                    });
                  },
                  icon: passwordObscure
                      ? Icon(Icons.remove_red_eye)
                      : Icon(Icons.remove_red_eye_outlined),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please fill out this field.';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters long.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              const Text(
                'Conferm password',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              // conferm password field
              MyTextFormField(
                hintText: 'Confirm your password',
                preIcon: Icon(Icons.lock),
                textFieldController: _confermPasswordController,
                isObscure: confermobscure,
                sufIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      confermobscure = !confermobscure;
                    });
                  },
                  icon: confermobscure
                      ? Icon(Icons.remove_red_eye)
                      : Icon(Icons.remove_red_eye_outlined),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'You need to conferm your password';
                  }
                  if (value != _passwordController.text) {
                    return 'Passwords do not match.';
                  }
                  return null;
                },
              ),
              // const SizedBox(height: 4),
              // forgot passowrd
              // Align(
              //   alignment: Alignment.topRight,
              //   child: InkWell(
              //     onTap: () {},
              //     child: const Text(
              //       'Forgot password',
              //       style: TextStyle(color: Color.fromARGB(255, 249, 155, 33)),
              //     ),
              //   ),
              // ),
              const SizedBox(height: 15),
              CustomButton(
                title: 'Sign-up',
                isLoading: _isLoading,
                onTap: () => _onSignUpPressed(),
              ),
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
                    onTap: _isLoading ? null : _onGooglePressed,
                  ),
                  const SizedBox(
                    width: 30,
                    child: Divider(color: Color.fromARGB(255, 237, 136, 4)),
                  ),
                  // apple
                  LogInWith(
                    name: 'Apple',
                    logoName: 'apple.png',
                    onTap: _isLoading ? null : _showAppleAlert,
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account?',
                    style: TextStyle(color: Color.fromARGB(255, 122, 121, 121)),
                  ),
                  const SizedBox(width: 5),
                  // Sign-up
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      Navigator.of(context).pushReplacementNamed('/log-in');
                    },
                    child: Text(
                      'Log-in',
                      style: TextStyle(
                        fontSize: 16,
                        color: const Color(0xFFA04A00),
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
