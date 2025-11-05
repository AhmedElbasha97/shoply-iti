import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/services/auth_service.dart';
import '../../data/models/user_model.dart';
import 'auth_state.dart';


class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService;

  AuthCubit(this._authService) : super(AuthInitial());

  Future<void> signIn({required String email, required String password}) async {
    emit(AuthLoading());
    try {
      final user = await _authService.signIn(email: email, password: password);
      if (user != null) {
        final userModel = UserModel(id: user.uid, name: user.displayName ?? '', email: user.email ?? '');
        emit(AuthSuccess(user: userModel));
      } else {
        emit(const AuthFailure(error: 'Sign in failed'));
      }
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }

  Future<void> signUp({required String email, required String password, required String name}) async {
    emit(AuthLoading());
    try {
      final user = await _authService.signUp(email: email, password: password);
      if (user != null) {
        final userModel = UserModel(id: user.uid, name: name, email: user.email ?? '');
        emit(AuthSuccess(user: userModel));
      } else {
        emit(const AuthFailure(error: 'Sign up failed'));
      }
    } catch (e) {
      emit(AuthFailure(error: e.toString()));
    }
  }
}
