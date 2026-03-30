import 'package:flutter/material.dart';
import 'entities/mylist.dart';

class MyListPlass extends StatelessWidget {
  const MyListPlass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: Mylist.listMylist.length,
        itemBuilder: (context, index) =>
            item(Mylist.listMylist[index]),
      ),
    );
  }

  Widget item(Mylist obj) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== ẢNH =====
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              obj.imageUrl ?? '',
              width: 110,
              height: 150,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(color: Colors.grey, width: 110, height: 150),
            ),
          ),

          const SizedBox(width: 12),

          // ===== THÔNG TIN =====
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // tên + sao
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        obj.name ?? '',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Icon(Icons.star, color: Colors.black),
                    const Icon(Icons.star, color: Colors.amber),
                  ],
                ),

                const SizedBox(height: 8),

                // đánh giá
                const Row(
                  children: [
                    Text(
                      '9.1',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 6),
                    Text('tuyệt vời · 67k đánh giá'),
                  ],
                ),

                const SizedBox(height: 8),

                // vị trí
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 18),
                    const SizedBox(width: 4),
                    Text("Phòng: ${obj.room}"),
                  ],
                ),

                const SizedBox(height: 6),

                Text("Số lượng: ${obj.count}"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
