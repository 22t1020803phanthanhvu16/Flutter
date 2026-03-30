import 'package:flutter/material.dart';
import 'package:flutter_application_1/Drawer.dart';
import 'package:flutter_application_1/My_List_Plass.dart';
import 'package:flutter_application_1/entities/mylist.dart';
import 'package:flutter_application_1/login.dart';
import 'package:flutter_application_1/Register.dart';
import 'My_classroom.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Mydrawer(),
    );
}
}