part of 'auth_cubit.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.success() = _Success;
  const factory AuthState.failure(String error) = _Failure;
  const factory AuthState.loggedOut() = _LoggedOut;
  const factory AuthState.loggedIn() = _LoggedIn;
}
