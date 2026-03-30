import 'package:flutter/material.dart';

class MyListPlass extends StatelessWidget {
  const MyListPlass({super.key});

  static const List<int> listmylistplass = [1, 2, 3, 4, 5];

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
  Widget item(int itemData) {
    return Container(
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                color: Colors.amberAccent,
              )
            ],
          )
          ],
      ),
      );
  }
}