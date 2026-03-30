import 'package:flutter/material.dart';
import 'login.dart';

void main() {
  runApp(const UserApiPage());
}

class UserApiPage extends StatelessWidget {
  const UserApiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DummyJSON Login',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}