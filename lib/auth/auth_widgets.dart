import 'package:firebase_auth/firebase_auth.dart';

/// نتيجة محاولة تسجيل الدخول: إما نجاح (user) أو رسالة خطأ (errorMessage).
class AuthResult {
  final User? user;
  final String? errorMessage;

  const AuthResult({this.user, this.errorMessage});

  bool get isSuccess => user != null;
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
    case 'too-many-requests':
      return 'Too many attempts. Please try again later.';
    case 'network-request-failed':
      return 'No internet connection.';
    case 'operation-not-allowed':
      return 'Email/Password sign-in is not enabled in Firebase.';
    default:
      return 'Login failed. Please try again.';
  }
}
