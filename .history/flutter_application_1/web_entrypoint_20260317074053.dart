import 'package:flutter/material.dart';

class MyClass extends StatelessWidget {
  const MyClass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          block1()
        ],
      ),
    );
  }
  block1(){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Text("XSL va Ung Dung"),
              Text("2025-2026.1.TIN4403.006"),
              Text("58 hoc vien")
            ],
          )
          
        ],
      ),
    );
  }

}