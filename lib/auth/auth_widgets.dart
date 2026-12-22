import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';

/// نتيجة محاولة تسجيل الدخول: إما نجاح (user) أو رسالة خطأ (errorMessage).
class AuthResult {
  final User? user;
  final String? errorMessage;

  const AuthResult({this.user, this.errorMessage});

  bool get isSuccess => errorMessage == null;
}

/// تسجيل الدخول بالبريد الإلكتروني وكلمة المرور.
Future<AuthResult> loginWithEmail({
  required String email,
  required String password,
}) async {
  try {
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    return AuthResult(user: credential.user);
  } on FirebaseAuthException catch (e) {
    return AuthResult(errorMessage: _mapAuthError(e.code));
  } catch (_) {
    return const AuthResult(
      errorMessage: 'Something went wrong. Please try again.',
    );
  }
}

/// إنشاء حساب جديد بالبريد الإلكتروني وكلمة المرور.
Future<AuthResult> signUpWithEmail({
  required String email,
  required String password,
  required String displayName,
}) async {
  try {
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
          email: email.trim(),
          password: password,
        );

    final user = credential.user;
    if (user == null) {
      return const AuthResult(
        errorMessage: 'Something went wrong. Please try again.',
      );
    }

    // الحساب أُنشئ بنجاح. حفظ الاسم تفصيل ثانوي ولا يجب أن يُفشل التسجيل.
    try {
      await user.updateDisplayName(displayName.trim());
      await user.reload();
    } catch (e) {
      debugPrint('Failed to save display name: $e');
    }

    return AuthResult(user: FirebaseAuth.instance.currentUser ?? user);
  } on FirebaseAuthException catch (e) {
    return AuthResult(errorMessage: _mapAuthError(e.code));
  } catch (e) {
    debugPrint('signUpWithEmail unexpected error: $e');
    return const AuthResult(
      errorMessage: 'Something went wrong. Please try again.',
    );
  }
}

/// تحويل أكواد Firebase التقنية إلى رسائل مفهومة للمستخدم.
String _mapAuthError(String code) {
  switch (code) {
    case 'invalid-email':
      return 'The email address is not valid.';
    case 'user-disabled':
      return 'This account has been disabled.';
    case 'user-not-found':
    case 'wrong-password':
    case 'invalid-credential':
      return 'Incorrect email or password.';
    case 'email-already-in-use':
      return 'An account already exists with this email.';
    case 'weak-password':
      return 'Password is too weak. Use at least 6 characters.';
    case 'too-many-requests':
      return 'Too many attempts. Please try again later.';
    case 'network-request-failed':
      return 'No internet connection.';
    case 'operation-not-allowed':
      return 'Email/Password sign-in is not enabled in Firebase.';
    default:
      return 'Something went wrong. Please try again.';
  }
}

// sign out
Future<void> signOut() async {
  await FirebaseAuth.instance.signOut();
}

/// إرسال رابط إعادة تعيين كلمة المرور إلى البريد.
Future<AuthResult> sendPasswordReset({required String email}) async {
  try {
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email.trim());
    return const AuthResult();
  } on FirebaseAuthException catch (e) {
    // بريد غير مسجّل: نعامله كنجاح حتى لا نكشف أي الإيميلات موجودة
    if (e.code == 'user-not-found') return const AuthResult();
    return AuthResult(errorMessage: _mapAuthError(e.code));
  } catch (e) {
    debugPrint('sendPasswordReset unexpected error: $e');
    return const AuthResult(
      errorMessage: 'Something went wrong. Please try again.',
    );
  }
}
