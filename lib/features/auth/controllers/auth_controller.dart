import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:social_noobs/core/utils/custom_snackbar.dart';
import 'package:social_noobs/features/auth/servcies/auth_service.dart';

final authControllerProvider = StateNotifierProvider<AuthController, bool>((
  ref,
) {
  return AuthController(service: ref.watch(authServiceProvider));
});

class AuthController extends StateNotifier<bool> {
  final AuthService _service;

  AuthController({required this._service}) : super(false);

  Future signup({
    required String name,
    required String email,
    required String password,
    required BuildContext con,
  }) async {
    state = true;
    final res = await _service.signup(
      password: password,
      email: email,
      name: name,
    );
    state = false;

    res.fold(
      (l) => customSnackBar(con, l.message),
      (r) => customSnackBar(con, r),
    );
  }

  Future signin({
    required String email,
    required String password,
    required BuildContext con,
  }) async {
    state = true;
    final res = await _service.signin(password: password, email: email);

    state = false;
    res.fold(
      (l) => customSnackBar(con, l.message),
      (r) => customSnackBar(con, r),
    );
  }

  Future signout() async {
    final res = await _service.signout();

    res.fold(
      (l) {
        print(l.message);
      },
      (r) {
        print('signout success');
      },
    );
  }
}
