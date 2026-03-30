import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey[300], // Màu nền giống ảnh của bạn
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF3E5F5), // Màu tím nhạt của thanh bar
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  // Nút Đăng Nhập
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.login, color: Colors.deepPurple),
                      label: const Text(
                        "Đăng Nhập",
                        style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  // Vạch kẻ đứng phân chia (tùy chọn)
                  Container(width: 1, height: 20, color: Colors.deepPurple.withOpacity(0.3)),
                  // Nút Đăng Ký
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.person_add, color: Colors.deepPurple),
                      label: const Text(
                        "Đăng Ký",
                        style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}