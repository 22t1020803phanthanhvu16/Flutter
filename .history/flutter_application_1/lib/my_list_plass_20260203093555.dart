import 'package:flutter/material.dart';
import 'package:flutter_application_1/entities/mylist.dart';

class MyListPlass extends StatelessWidget {
  const MyListPlass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Danh sách khách sạn"),
      ),
      body: ListView.builder(
        itemCount: hotelList.length,
        itemBuilder: (context, index) {
          final hotel = hotelList[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: Row(
              children: [
                // Ảnh khách sạn
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    hotel.image,
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(width: 10),

                // Thông tin khách sạn
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hotel.name,
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 5),
                        Text(hotel.rating),
                        const SizedBox(height: 5),
                        Text(hotel.location),
                        const SizedBox(height: 5),
                        Text(
                          hotel.price,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
