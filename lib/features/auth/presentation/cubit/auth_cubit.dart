import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/repos/auth_repo.dart';

part 'auth_state.dart';
part 'auth_cubit.freezed.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authRepo) : super(const AuthState.initial());
  final AuthRepo _authRepo;

  void login(String email, String password) async {
    emit(const AuthState.loading());
    final result = await _authRepo.login(email, password);
    result.fold(
      (failure) => emit(AuthState.failure(failure.message)),
      (_) => emit(const AuthState.success()),
    );
  }

  void register(String name, String email, String password) async {
    emit(const AuthState.loading());
    final result = await _authRepo.register(name, email, password);
    result.fold(
      (failure) => emit(AuthState.failure(failure.message)),
      (_) => emit(const AuthState.success()),
    );
  }

  void logout() async {
    emit(const AuthState.loading());
    final result = await _authRepo.logout();
    result.fold(
      (failure) => emit(AuthState.failure(failure.message)),
      (_) => emit(const AuthState.success()),
    );
  }

  void forgotPassword(String email) async {
    emit(const AuthState.loading());
    final result = await _authRepo.forgotPassword(email);
    result.fold(
      (failure) => emit(AuthState.failure(failure.message)),
      (_) => emit(const AuthState.success()),
    );
  }

  void checkLoginStatus() async {
    emit(const AuthState.loading());
    final isLoggedIn = await _authRepo.isLoggedIn();
    if (isLoggedIn) {
      emit(const AuthState.success());
    } else {
      emit(const AuthState.initial());
    }
  }
}
