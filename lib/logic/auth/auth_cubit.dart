import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(const AuthState.loading());

  final AuthRepository _repository;

  Future<void> checkAuth() async {
    emit(const AuthState.loading());
    final user = await _repository.getCurrentUser();
    if (user == null) {
      emit(const AuthState.unauthenticated());
    } else {
      emit(AuthState.authenticated(user));
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    try {
      emit(const AuthState.loading());
      final user = await _repository.signIn(email: email, password: password);
      emit(AuthState.authenticated(user));
    } catch (error) {
      emit(AuthState.error('Не удалось войти: $error'));
      emit(const AuthState.unauthenticated());
    }
  }

  Future<void> signUp({required String email, required String password}) async {
    try {
      emit(const AuthState.loading());
      final user = await _repository.signUp(email: email, password: password);
      emit(AuthState.authenticated(user));
    } catch (error) {
      emit(AuthState.error('Не удалось зарегистрироваться: $error'));
      emit(const AuthState.unauthenticated());
    }
  }

  Future<void> signInDemo() async {
    try {
      emit(const AuthState.loading());
      final user = await _repository.signInDemo();
      emit(AuthState.authenticated(user));
    } catch (error) {
      emit(AuthState.error('Не удалось выполнить демо-вход: $error'));
      emit(const AuthState.unauthenticated());
    }
  }

  Future<void> signOut() async {
    await _repository.signOut();
    emit(const AuthState.unauthenticated());
  }
}
