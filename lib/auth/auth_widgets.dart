import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// نتيجة محاولة تسجيل الدخول: إما نجاح (user) أو رسالة خطأ (errorMessage).
class AuthResult {
  final User? user;
  final String? errorMessage;
  final bool isCancelled;
  const AuthResult({this.user, this.errorMessage, this.isCancelled = false});
  bool get isSuccess => errorMessage == null && !isCancelled;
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
    // إرسال رابط التحقق. فشله لا يجب أن يُفشل التسجيل.
    // try {
    //   await user.sendEmailVerification();
    // } catch (e) {
    //   debugPrint('Failed to send verification email: $e');
    // }
    try {
      await user.sendEmailVerification();
      debugPrint('✅ Verification email sent to ${user.email}');
    } on FirebaseAuthException catch (e) {
      debugPrint('❌ Verification failed: code=${e.code} message=${e.message}');
    } catch (e) {
      debugPrint('❌ Verification failed: $e');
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
    if (e.code == 'email-already-in-use') {
      return _resumeUnverifiedSignUp(email: email, password: password);
    }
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
    case 'account-exists-with-different-credential':
      return 'An account already exists with this email using another sign-in method.';
    default:
      return 'Something went wrong. Please try again.';
  }
}

/// تسجيل الخروج من Firebase ومن Google معاً.
Future<void> signOut() async {
  try {
    await GoogleSignIn.instance.signOut();
  } catch (e) {
    // فشل الخروج من Google لا يجب أن يمنع الخروج من Firebase
    debugPrint('Google signOut failed: $e');
  }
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

/// إعادة إرسال رابط التحقق للمستخدم الحالي.
Future<AuthResult> resendVerificationEmail() async {
  try {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return const AuthResult(errorMessage: 'Please log in again.');
    }
    await user.sendEmailVerification();
    return const AuthResult();
  } on FirebaseAuthException catch (e) {
    return AuthResult(errorMessage: _mapAuthError(e.code));
  } catch (e) {
    debugPrint('resendVerificationEmail error: $e');
    return const AuthResult(
      errorMessage: 'Something went wrong. Please try again.',
    );
  }
}

/// هل ضغط المستخدم رابط التحقق؟
Future<bool> checkEmailVerified() async {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) return false;
  await user.reload(); // تحديث البيانات من السيرفر
  return FirebaseAuth.instance.currentUser?.emailVerified ?? false;
}

/// إلغاء تسجيل لم يكتمل (مثلاً أخطأ المستخدم في كتابة بريده).
Future<void> cancelUnverifiedSignUp() async {
  final user = FirebaseAuth.instance.currentUser;
  try {
    if (user != null && !user.emailVerified) {
      await user.delete();
    }
  } catch (e) {
    debugPrint('cancelUnverifiedSignUp delete failed: $e');
  }
  await FirebaseAuth.instance.signOut();
}

/// المستخدم سجّل سابقاً ولم يكمل التحقق، فنستأنف تسجيله بدل أن نرفضه.
Future<AuthResult> _resumeUnverifiedSignUp({
  required String email,
  required String password,
}) async {
  const alreadyExists = AuthResult(
    errorMessage: 'An account already exists with this email.',
  );

  try {
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = credential.user;
    if (user == null) return alreadyExists;

    // حساب مفعّل فعلاً: ليس تسجيلاً ناقصاً
    if (user.emailVerified) {
      await FirebaseAuth.instance.signOut();
      return alreadyExists;
    }

    // تسجيل ناقص: نعيد إرسال الرابط ونتابع لصفحة التحقق
    try {
      await user.sendEmailVerification();
    } catch (e) {
      debugPrint('Failed to resend verification email: $e');
    }
    return AuthResult(user: user);
  } catch (_) {
    // كلمة مرور مختلفة أو أي فشل آخر
    return alreadyExists;
  }
}

/// تسجيل الدخول بحساب Google.
Future<AuthResult> signInWithGoogle() async {
  try {
    // 1) شاشة اختيار حساب Google
    final googleUser = await GoogleSignIn.instance.authenticate();

    // 2) التوكن الذي يثبت هوية المستخدم
    final idToken = googleUser.authentication.idToken;
    if (idToken == null) {
      return const AuthResult(
        errorMessage: 'Google sign-in failed. Please try again.',
      );
    }

    // 3) تحويله إلى credential يفهمه Firebase
    final credential = GoogleAuthProvider.credential(idToken: idToken);

    // 4) الدخول إلى Firebase (وإنشاء الحساب تلقائياً أول مرة)
    final userCredential = await FirebaseAuth.instance.signInWithCredential(
      credential,
    );

    return AuthResult(user: userCredential.user);
  } on GoogleSignInException catch (e) {
    // أغلق المستخدم الشاشة: ليس خطأ
    if (e.code == GoogleSignInExceptionCode.canceled) {
      debugPrint('Google sign-in canceled: ${e.description}');
      return const AuthResult(isCancelled: true);
    }
    debugPrint('Google sign-in error: code=${e.code} ${e.description}');
    return const AuthResult(
      errorMessage: 'Google sign-in failed. Please try again.',
    );
  } on FirebaseAuthException catch (e) {
    return AuthResult(errorMessage: _mapAuthError(e.code));
  } catch (e) {
    debugPrint('signInWithGoogle unexpected error: $e');
    return const AuthResult(
      errorMessage: 'Something went wrong. Please try again.',
    );
  }
}
