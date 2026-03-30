import 'package:flutter/material.dart';

class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          block1(),block2(),block3(),block4()
        ],
      ),
    );
  }
  block1(){
    var url = "https://images.unsplash.com/photo-1768325400062-2b63fec226c3?q=80&w=1175&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
    return Image.network(url);
  }
  block2(){
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("HOÀNG THÀNH HUẾ"),
              Text("Thành Phố Huế")
            ],
          ),
          Row(children: [
            Icon(Icons.star, color: Colors.red,),
            Text("41")
          ],)
        ],
      ),
    );

  }
  block3(){
    return Padding(
       padding: const EdgeInsets.all(50.0),
       child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Icon(Icons.call, color: Colors.blue,),
              Text("CALL"),
            ],
          ),
          Column(
            children: [
              Icon(Icons.route, color: Colors.blue,),
              Text("ROUTE"),
            ],
          ),
          Column(
            children: [
              Icon(Icons.share, color: Colors.blue,),
              Text("SHARE"),
            ],
          )
        ],
       ),
     );
  }
  block4(){
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text("Hoàng thành được xây dựng năm 1804, nhưng mãi đến năm 1833 đời vua Minh Mạng mới hoàn chỉnh toàn bộ hệ thống cung điện với khoảng 147 công trình.Hoàng thành có mặt bằng gần vuông, mỗi bề khoảng 600 mét, xây bằng gạch, cao 4m, dày 1m, xung quanh có hào bảo vệ, có 4 cửa để ra vào: Cửa chính (phía Nam) là Ngọ Môn, phía Đông có cửa Hiển Nhơn, phía Tây có cửa Chương Đức, phía Bắc có cửa Hòa Bình. Các cầu và hồ được đào chung quanh phía ngoài thành đều có tên Kim Thủy."),
    );

  }
  }
