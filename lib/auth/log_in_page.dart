import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vocabo/auth/auth_widgets.dart';
import 'package:vocabo/components/custom_button.dart';
import 'package:vocabo/components/log_in_with.dart';
import 'package:vocabo/components/my_text_form_field.dart';

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  final _emailController = TextEditingController();

  final _passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool _isLoading = false;
  // log in method
  Future<void> _onLoginPressed() async {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _isLoading = true);
    final result = await loginWithEmail(
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (result.isSuccess) {
      setState(() => _isLoading = false);

      // الانتقال للصفحة الرئيسية
      Navigator.pushReplacementNamed(context, '/homepage');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color.fromARGB(255, 126, 229, 129),
          content: const Text('Login successful!'),
        ),
      );
    } else {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color.fromARGB(255, 247, 25, 9),
          content: Text(result.errorMessage!),
        ),
      );
    }
  }

  // reset password
  Future<void> _onSendPressed() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final result = await sendPasswordReset(email: _emailController.text);

    if (!mounted) return;
    setState(() => _isLoading = false);

    final message = result.isSuccess
        ? 'If an account exists for this email, a reset link has been sent.'
        : result.errorMessage!;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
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

  // appel tapped
  void _showAppleAlert() {
    showDialog(
      useSafeArea: true,
      context: context,
      builder: (builder) => AlertDialog(
        backgroundColor: const Color.fromARGB(255, 247, 231, 210),
        content: Text('These feature is comming soon 😊'),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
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
                  if (value!.isEmpty) {
                    return 'Please type your email';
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
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Please type your password';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 4),
              // forgot passowrd
              Align(
                alignment: Alignment.topRight,
                child: InkWell(
                  onTap: () => _onSendPressed(),
                  child: const Text(
                    'Forgot password',
                    style: TextStyle(color:  Color(0xFFA04A00)),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              CustomButton(
                title: 'Log-in',
                isLoading: _isLoading,
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    _onLoginPressed();
                  }
                },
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
                    'Don\'t have an account?',
                    style: TextStyle(color: Color.fromARGB(255, 122, 121, 121)),
                  ),
                  const SizedBox(width: 5),
                  // Sign-up
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      Navigator.of(context).pushReplacementNamed('/sign-up');
                    },
                    child: Text(
                      'Sign-up',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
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
