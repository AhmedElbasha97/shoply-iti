// lib/features/auth/presentation/cubit/auth_state.dart
import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthValidationError extends AuthState {
  final Map<String, String?> errors;
  AuthValidationError(this.errors);
}
class AuthUnauthenticated extends AuthState {}
//firebase states(apis)

class AuthAuthenticated extends AuthState {
  final User user;
  AuthAuthenticated(this.user);
}





class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}
