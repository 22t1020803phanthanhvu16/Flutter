import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_application_1/entities/classroom.dart';

class MyClassroom extends StatelessWidget {
  const MyClassroom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
body: ListView(
  children: List.generate(
    Classroom.listClassroom.length,
    (index) => item(Classroom.listClassroom[index]),
  ),
)
);
}
Widget item(Classroom obj) {
  return Container(
    height: 150,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
     image: DecorationImage(
      image: NetworkImage(obj.imageUrl??
      'https://images.unsplash.com/photo-1768325400062-2b63fec226c3?q=80&w=1175&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
     ),
     fit: BoxFit.cover, )
    ),
    margin: EdgeInsets.all(10),
    padding: EdgeInsets.all(10),
  
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                obj.name??'ten lop khong ton tai', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),),
              Text(
                obj.room??'0000', style: TextStyle(fontSize: 15, color: Colors.white),),
            ],
          ),
          Text('${obj.count??0} hoc vien', style: TextStyle(fontSize: 15, color: const Color.fromARGB(255, 22, 0, 220)),),
        ],
        
      ),
      Icon(Icons.more_horiz),
      
    ],
  ),
  );

}
}