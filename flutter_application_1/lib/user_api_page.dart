import 'package:flutter/material.dart';

class UserApiPage extends StatelessWidget {
  final String username;
  final String accessToken;

  const UserApiPage({
    super.key,
    required this.username,
    required this.accessToken,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User API Page"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Username: $username"),
            const SizedBox(height: 10),
            Text("Access Token: $accessToken"),
          ],
        ),
      ),
    );
  }
}