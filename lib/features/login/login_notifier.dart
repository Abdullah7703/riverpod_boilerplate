import 'package:riverpod_boilerplate/features/login/login_repository.dart';
import 'package:riverpod_boilerplate/features/login/login_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final loginRepositoryProvider = Provider<LoginRepository>((ref) {
  return LoginRepository();
}); // calling the repository to the notifier

final loginProvider = NotifierProvider<LoginNotifier, LoginState>(() {
  return LoginNotifier();
}); // calling the state to the notifier


class LoginNotifier extends Notifier<LoginState> {
  LoginRepository get _repo => ref.read(loginRepositoryProvider);


  @override
  LoginState build() { // init function
    final state = const LoginState();
    _loadSavedCredentials();
    return state;
  }


  void _loadSavedCredentials() async {
    final saved = await _repo.getSavedCredentials();
    if (saved != null) {
      state = state.copyWith(
        username: saved['username'],
        password: saved['password'],
        rememberMe: true,
      );
    }
  }

  void updateUsername(String value) {
    state = state.copyWith(username: value);
  }

  void updatePassword(String value) {
    state = state.copyWith(password: value);
  }

  void togglePasswordVisibility() {
    state = state.copyWith(
      isPasswordVisible: !state.isPasswordVisible,
    );
  }


  void toggleRememberMe(bool value) {
    state = state.copyWith(rememberMe: value);
  }


  Future<void> login() async {
    state = state.copyWith(isLoading: true);

    final success = await _repo.login(
      username: state.username,
      password: state.password,
    );

    if (success && state.rememberMe) {
      await _repo.saveCredentials(
        state.username,
        state.password,
      );
    }

    state = state.copyWith(isLoading: false);

    // navigation handled in UI via ref.listen ✅
  }
}
