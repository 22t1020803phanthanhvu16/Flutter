import 'package:flutter/material.dart';
import 'entities/mylist.dart';

class MyListPlass extends StatelessWidget {
  const MyListPlass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7EEF7),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: Mylist.listMylist.length,
        itemBuilder: (context, index) => _item(Mylist.listMylist[index]),
      ),
    );
  }

  Widget _item(Mylist obj) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF7EEF7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // sát trên
        children: [
          // Ảnh bên trái
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 110,
              height: 150,
              color: Colors.grey.shade600,
              // Nếu muốn dùng ảnh mạng từ obj.imageUrl, mở comment dưới:
              // child: Image.network(
              //   obj.imageUrl ?? '',
              //   fit: BoxFit.cover,
              //   errorBuilder: (_, __, ___) => Container(color: Colors.grey.shade600),
              // ),
            ),
          ),

          const SizedBox(width: 12),

          // Nội dung bên phải
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, // sát trái
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Title + sao
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      obj.name ?? "data",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.star, size: 20, color: Colors.black),
                    const SizedBox(width: 4),
                    const Icon(Icons.star, size: 20, color: Colors.amber),
                  ],
                ),

                const SizedBox(height: 10),

                // 9.1 tuyet voi...
                Row(
                  children: const [
                    Text(
                      "9.1",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 6),
                    Text(
                      "tuyệt vời",
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(width: 6),
                    Text(
                      "· 67k đánh giá",
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // location
                Row(
                  children: const [
                    Icon(Icons.location_on, size: 20, color: Colors.black),
                    SizedBox(width: 6),
                    Text(
                      "cách bạn 17km",
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
