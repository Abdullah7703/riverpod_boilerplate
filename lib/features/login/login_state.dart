class LoginState {
  final String username;
  final String password;
  final bool isPasswordVisible;
  final bool isLoading;
  final bool rememberMe;
  
  // this tells the default value/state of variables
  const LoginState({
    this.username = '',
    this.password = '',
    this.isPasswordVisible = false,
    this.isLoading = false,
    this.rememberMe = false,
  });

  LoginState copyWith({
    String? username,
    String? password,
    bool? isPasswordVisible,
    bool? isLoading,
    bool? rememberMe,
  }) {
    return LoginState(
      username: username ?? this.username,
      password: password ?? this.password,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isLoading: isLoading ?? this.isLoading,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }
}
