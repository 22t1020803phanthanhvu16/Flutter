import 'package:flutter/material.dart';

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
              Image.network('https://example.com/image.png'),
              Positioned(
                bottom: 0,
                right: 0,
                child: Icon(Icons.play_circle_fill, color: Colors.white, size: 30,),
              ),
            ],
          )
          ],
      ),
      );
  }
}