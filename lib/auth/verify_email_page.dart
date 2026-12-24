import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'auth_widgets.dart';

class VerifyEmailPage extends StatefulWidget {
  const VerifyEmailPage({super.key});

  @override
  State<VerifyEmailPage> createState() => _VerifyEmailPageState();
}

class _VerifyEmailPageState extends State<VerifyEmailPage> {
  Timer? _checkTimer;
  Timer? _cooldownTimer;
  int _cooldown = 0;
  bool _isChecking = false;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();
    // فحص تلقائي كل 3 ثوانٍ
    _checkTimer = Timer.periodic(
      const Duration(seconds: 3),
      (_) => _checkVerified(silent: true),
    );
  }

  @override
  void dispose() {
    _checkTimer?.cancel();
    _cooldownTimer?.cancel();
    super.dispose();
  }

  Future<void> _checkVerified({bool silent = false}) async {
    if (_isChecking) return;
    _isChecking = true;

    final verified = await checkEmailVerified();
    _isChecking = false;

    if (!mounted) return;

    if (verified) {
      _checkTimer?.cancel();
      Navigator.pushReplacementNamed(context, '/homepage');
    } else if (!silent) {
      _showMessage('Not verified yet. Please open the link in your email.');
    }
  }

  Future<void> _resend() async {
    setState(() => _isResending = true);
    final result = await resendVerificationEmail();
    if (!mounted) return;
    setState(() => _isResending = false);

    if (result.isSuccess) {
      _showMessage('Verification link sent again.');
      _startCooldown();
    } else {
      _showMessage(result.errorMessage!);
    }
  }

  void _startCooldown() {
    setState(() => _cooldown = 60);
    _cooldownTimer?.cancel();
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return timer.cancel();
      if (_cooldown <= 1) {
        timer.cancel();
        setState(() => _cooldown = 0);
      } else {
        setState(() => _cooldown--);
      }
    });
  }

  Future<void> _wrongEmail() async {
    _checkTimer?.cancel();
    await cancelUnverifiedSignUp();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/sign-up');
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final email = FirebaseAuth.instance.currentUser?.email ?? '';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.mark_email_unread_outlined, size: 80),
              const SizedBox(height: 24),
              const Text(
                'Verify your email',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                'We sent a verification link to\n$email\n\n'
                'Open it to activate your account. '
                "Don't forget to check your Spam folder.",
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isChecking ? null : () => _checkVerified(),
                child: const Text("I've verified my email"),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: (_cooldown > 0 || _isResending) ? null : _resend,
                child: Text(
                  _cooldown > 0 ? 'Resend in ${_cooldown}s' : 'Resend email',
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: _wrongEmail,
                child: const Text('Wrong email? Sign up again'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
