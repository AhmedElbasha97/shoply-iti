// lib/features/auth/presentation/cubit/auth_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../../../core/data/datasources/storage_local_data_source.dart';
import '../../../../core/utils/validation.dart';
import '../../../home/presentation/pages/product_page_warpper.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  AuthCubit() : super(AuthInitial()) {
    _auth.authStateChanges().listen((user) {
      if (user != null) {
        emit(AuthAuthenticated(user));
      } else {
        emit(AuthUnauthenticated());
      }
    });
  }

  // 🔍 Validate user inputs using existing validation.dart
  Map<String, String?> _validate(String email, String password) {
    return {
      'email': Validation.validateEmail(email),
      'password':  Validation.validatePassword(password),
    };
  }

  /// 🟢 Sign In
  Future<void> signIn(String email, String password,context) async {
    final errors = _validate(email, password);
    if (errors.values.any((e) => e != null)) {
      emit(AuthValidationError(errors));
      return;
    }

    emit(AuthLoading());
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final storage = StorageLocalDataSource.instance;
      storage.setUserId(cred.user?.uid??"");
      emit(AuthAuthenticated(cred.user!));
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ProductsPageWrapper()),
      );
    } on FirebaseAuthException catch (e) {
      emit(AuthError(_firebaseError(e)));
    } catch (e) {
      emit(AuthError('Unexpected error occurred: $e'));
    }
  }

  /// 🆕 Register
  Future<void> register(String email, String password,context) async {
    final errors = _validate(email, password);
    if (errors.values.any((e) => e != null)) {
      emit(AuthValidationError(errors));
      return;
    }

    emit(AuthLoading());
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final storage = StorageLocalDataSource.instance;
      storage.setUserId(cred.user?.uid??"");

      emit(AuthAuthenticated(cred.user!));
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ProductsPageWrapper()),
      );
    } on FirebaseAuthException catch (e) {
      emit(AuthError(_firebaseError(e)));
    } catch (e) {
      emit(AuthError('Unexpected error occurred: $e'));
    }
  }

  /// 🔁 Reset Password
  Future<void> sendPasswordReset(String email) async {
    final emailError =  Validation.validateEmail(email);
    if (emailError != null) {
      emit(AuthValidationError({'email': emailError}));
      return;
    }

    emit(AuthLoading());
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      emit(AuthUnauthenticated());
    } on FirebaseAuthException catch (e) {
      emit(AuthError(_firebaseError(e)));
    }
  }

  /// 🚪 Sign Out
  Future<void> signOut() async {
    emit(AuthLoading());
    try {
      await _auth.signOut();
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError('Failed to sign out: $e'));
    }
  }

  /// 🧾 Error mapping
  String _firebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Invalid email format.';
      case 'user-disabled':
        return 'User account has been disabled.';
      case 'user-not-found':
        return 'No account found for that email.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'weak-password':
        return 'Password is too weak.';
      case 'network-request-failed':
        return 'No internet connection.';
      default:
        return e.message ?? 'Authentication failed (${e.code})';
    }
  }
}
