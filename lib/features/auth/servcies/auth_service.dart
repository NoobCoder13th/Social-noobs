import 'package:fpdart/fpdart.dart';
import 'package:riverpod/riverpod.dart';
import 'package:social_noobs/core/failure.dart';
import 'package:social_noobs/core/providers/supabase_provider.dart';
import 'package:social_noobs/core/typedef.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(client: ref.watch(supaClientProvider));
});

class AuthService {
  final SupabaseClient _client;

  AuthService({required this._client});

  FET<String> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      await _client.auth.signUp(
        password: password,
        email: email,
        data: {'name': name},
      );
      return right('Success');
    } on AuthException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FET<String> signin({required String email, required String password}) async {
    try {
      await _client.auth.signInWithPassword(password: password, email: email);
      return right('Signin Success');
    } on AuthException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FEV signout() async {
    try {
      await _client.auth.signOut();
      return right(null);
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }
}
