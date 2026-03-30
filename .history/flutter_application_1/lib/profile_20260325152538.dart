import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thông tin cá nhân"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage:
                  NetworkImage("https://i.pravatar.cc/150?img=3"),
            ),
            SizedBox(height: 20),
            Text(
              "Hồ Khánh Huyền",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              "Sinh viên CNTT",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}