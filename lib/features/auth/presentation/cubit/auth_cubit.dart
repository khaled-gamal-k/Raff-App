import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/services/prefs_service.dart';
import '../../../../core/utils/app_constants.dart';
import '../../data/repos/auth_repo.dart';

part 'auth_state.dart';
part 'auth_cubit.freezed.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authRepo) : super(const AuthState.initial());
  final AuthRepo _authRepo;

  void login(String email, String password) async {
    emit(const AuthState.loading());
    final result = await _authRepo.login(email, password);
    result.fold((failure) => emit(AuthState.failure(failure.message)), (
      _,
    ) async {
      await PrefsService.setData(AppConstants.isLoggedIn, true);
      emit(const AuthState.success());
    });
  }

  void register(String name, String email, String password) async {
    emit(const AuthState.loading());
    final result = await _authRepo.register(name, email, password);
    result.fold((failure) => emit(AuthState.failure(failure.message)), (
      _,
    ) async {
      await PrefsService.setData(AppConstants.isLoggedIn, true);
      emit(const AuthState.success());
    });
  }

  void logout() async {
    emit(const AuthState.loading());
    final result = await _authRepo.logout();
    result.fold((failure) => emit(AuthState.failure(failure.message)), (
      _,
    ) async {
      await PrefsService.setData(AppConstants.isLoggedIn, false);
      emit(const AuthState.success());
    });
  }

  void forgotPassword(String email) async {
    emit(const AuthState.loading());
    final result = await _authRepo.forgotPassword(email);
    result.fold(
      (failure) => emit(AuthState.failure(failure.message)),
      (_) => emit(const AuthState.success()),
    );
  }

  Future<void> checkLoginStatus() async {
    emit(const AuthState.loading());
    final isLoggedIn = _authRepo.isLoggedIn();
    log('User is logged in: $isLoggedIn');
    await Future.delayed(const Duration(seconds: 2));
    await PrefsService.setData(AppConstants.isLoggedIn, isLoggedIn);
    if (isLoggedIn) {
      emit(const AuthState.loggedIn());
    } else {
      emit(const AuthState.initial());
    }
  }
}
