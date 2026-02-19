import 'package:flutter/material.dart';
import 'package:riverpod_boilerplate/features/login/login_notifier.dart';
import 'package:riverpod_boilerplate/features/login/login_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer(
        builder: (context, ref, _) {
          final state = ref.watch(loginProvider);
          final notifier = ref.read(loginProvider.notifier);


          ref.listen<LoginState>(loginProvider, (prev, next) {
            if (prev?.isLoading == true &&
                next.isLoading == false) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Login finished')),
              );
            }
          });


          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Login Page'),
                const SizedBox(height: 20),


                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      TextField(
                        onChanged: notifier.updateUsername,
                        decoration: const InputDecoration(
                          labelText: 'Username',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      
                      
                      TextField(
                        onChanged: notifier.updatePassword,
                        obscureText: !state.isPasswordVisible,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(
                              state.isPasswordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed:
                                notifier.togglePasswordVisibility,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),


                CheckboxListTile(
                  value: state.rememberMe,
                  onChanged: (v) => notifier.toggleRememberMe(v ?? false),
                  title: const Text('Remember me'),
                ),
                const SizedBox(height: 20),


                ElevatedButton(
                  onPressed: state.isLoading
                      ? null
                      : notifier.login,
                  child: state.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Login'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}