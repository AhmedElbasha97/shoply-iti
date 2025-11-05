
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Sign Up
  Future<User?> signUp({required String email, required String password}) async {
    try {
      final result = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return result.user;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Sign Up failed';
    }
  }

  // Sign In
  Future<User?> signIn({required String email, required String password}) async {
    try {
      final result = await _auth.signInWithEmailAndPassword(email: email, password: password);
      return result.user;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Sign In failed';
    }
  }

  // Sign Out
  Future<void> signOut() async => await _auth.signOut();
}
