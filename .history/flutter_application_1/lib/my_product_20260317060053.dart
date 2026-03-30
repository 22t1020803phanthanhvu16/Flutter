import 'package:flutter/material.dart';

class MyProduct extends StatelessWidget {
  const MyProduct({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product List"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      // Màu nền xám nhạt cho toàn bộ trang
      backgroundColor: Colors.grey[300],
      body: ListView(
        children: [
          // Mỗi hàm buildItem là một dòng sản phẩm
          buildItem("Táo", "1kg", "2.0"),
          buildItem("Xoài", "1kg", "2.0"),
          buildItem("Chuối", "1kg", "2.0"),
          buildItem("Dưa hấu", "1kg", "2.0"),
          buildItem("Kiwi", "1kg", "2.0"),
          buildItem("Cam", "1kg", "2.0"),
        ],
      ),
    );
  }

  // Hàm tạo một dòng sản phẩm (Widget)
  Widget buildItem(String name, String unit, String price) {
    return Container(
      margin: EdgeInsets.only(bottom: 2), // Tạo đường kẻ mỏng giữa các dòng
      color: Colors.grey[200], // Màu nền của mỗi dòng
      padding: EdgeInsets.all(10),
      child: Row(
        children: [
          // Ô chứa ảnh (Giả lập bằng màu xám nếu bạn chưa có file ảnh)
          Container(
            width: 80,
            height: 60,
            color: Colors.white,
            child: Icon(Icons.image, color: Colors.grey), 
          ),
          
          // Phần thông tin ở giữa
          Expanded(
            child: Column(
              children: [
                Text("Name: $name", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Unit: $unit", style: TextStyle(color: Colors.grey)),
                Text("Price: $price", style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),

          // Nút bấm bên phải
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black, // Màu nút
              foregroundColor: Colors.white, // Màu chữ
              shape: StadiumBorder(),        // Bo tròn hai đầu
            ),
            child: Text("Add to card"),
          ),
        ],
      ),
    );
  }
}