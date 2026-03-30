import 'package:flutter/material.dart';
import 'package:flutter_application_1/entities/mylistplass.dart';
class MyListPlass extends StatelessWidget {
  const MyListPlass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
      children: List.generate(
        MyListPlass.listmylistplass.length,
        (index) => item(MyListPlass.listmylistplass[index], ),
      ),
      )
    );

  }
  Widget item(int index) {
    return Container(
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                color: Colors.amberAccent,
              ),
              Container(
                color: Colors.amber,
                width: 100,
                height: 100,
              )
            ],
          )
          ],
      ),
      );
  }
}