import 'package:flutter/material.dart';
import 'package:riverpod_boilerplate/features/login/login_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    ProviderScope(child: const MainApp()), // creates riverpod's global container, so widgets can read/watch app-wide
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Login(),
        ),
      ),
    );
  }
}