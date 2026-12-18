import 'package:dartz/dartz.dart';

import 'package:raff_app/core/network/api_error_handler.dart';

import '../../../../core/network/supabase_service.dart';
import 'auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final SupabaseService _supabaseService;
  AuthRepoImpl(this._supabaseService);

  @override
  Future<Either<ApiErrorHandler, Unit>> forgotPassword(String email) async {
    try {
      await _supabaseService.resetPassword(email);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure.from(e));
    }
  }

  @override
  bool isLoggedIn() => _supabaseService.isLoggedIn();

  @override
  Future<Either<ApiErrorHandler, Unit>> login(
    String email,
    String password,
  ) async {
    try {
      await _supabaseService.signIn(email, password);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure.from(e));
    }
  }

  @override
  Future<Either<ApiErrorHandler, Unit>> logout() async {
    try {
      await _supabaseService.signOut();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure.from(e));
    }
  }

  @override
  Future<Either<ApiErrorHandler, Unit>> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      await _supabaseService.signUp(name, email, password);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure.from(e));
    }
  }
}
