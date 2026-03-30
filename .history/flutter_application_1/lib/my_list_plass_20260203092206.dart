import 'package:flutter/material.dart';
import 'package:flutter_application_1/entities/mylist.dart';
class MyListPlass extends StatelessWidget {
  const MyListPlass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
      children: List.generate(
        Mylist.listMylist.length,
        (index) => item(Mylist.listMylist[index]),
      ),
      )
    );
  }
  Widget item(Mylist obj) {
    return Container(
      margin: EdgeInsets.all(10),
      child: Row(
        
        children: [
          Stack(
            children: [
              Container(
                color: const Color.fromARGB(255, 211, 165, 0),
              ),
              Container(
                color: const Color.fromARGB(255, 93, 93, 92),
                width: 100,
                height: 200,
              )
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("data"),
                    Icon(Icons.star, )
                  ],
                ),
                Icon( Icons.star, color: Colors.yellow, ),
              ],
            ),
            Column(
              children: [
                Row(
                  children: [
                    Text('9.1'),
                    Text('tuyet voi.67k danh gia'),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.location_on),
                    Text('cach you 17km'),
                  ],
                ),
              ],
            )
          ],
        ),
         Padding(
           padding: EdgeInsets.only(right: 300,top: 100),
           child: Column(
            
            children: [
              Text('vvvv'),
              Text('vvvv'),
              Text('vvvv'),
              Text('vvvv'),
              Text('vvvv'),
            ],
           ),
         )
            ],
          )
        
          ],
          
      ),
      );
  }
}