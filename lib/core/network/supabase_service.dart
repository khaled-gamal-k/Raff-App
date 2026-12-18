import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  Future<void> signUp(String name, String email, String password) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
      data: {'name': name},
    );

    final user = response.user;
    if (user == null) {
      throw const AuthException('Sign up failed', code: 'signup_failed');
    }

    if (user.identities?.isEmpty ?? false) {
      throw const AuthException(
        'User already registered',
        code: 'user_already_exists',
      );
    }
  }

  Future<void> signIn(String email, String password) async =>
      await _client.auth.signInWithPassword(email: email, password: password);

  Future<void> signOut() async => await _client.auth.signOut();

  bool isLoggedIn() => _client.auth.currentSession != null;

  Future<void> resetPassword(String email) async {
    // TODO: add redirectTo once deep links are set up.
    await _client.auth.resetPasswordForEmail(email);
  }
}
