import 'package:dartz/dartz.dart';
import 'package:raff_app/core/network/api_error_handler.dart';

abstract class AuthRepo {
  Future<Either<ApiErrorHandler, Unit>> login(String email, String password);
  Future<Either<ApiErrorHandler, Unit>> register(
    String name,
    String email,
    String password,
  );
  Future<Either<ApiErrorHandler, Unit>> logout();
  Future<Either<ApiErrorHandler, Unit>> forgotPassword(String email);
  bool isLoggedIn();
}
