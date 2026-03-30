import 'package:flutter/material.dart';
import 'package:flutter_application_1/entities/mylist.dart';
class MyListPlass extends StatelessWidget {
  const MyListPlass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
      children: List.generate(
        MyList.listMylist.length,
        (index) => item(MyList.listMylist[index]),
      ),
      )
    );
  }
  Widget item(Mylist obj) {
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
          ),
        Column(
          children: [
            Column(
              children: [
                Row(
                  children: [
                    Text("data"),
                    Icon(Icons.star)
                  ],
                )
              ],
            )
          ],
        )
          ],
      ),
      );
  }
}