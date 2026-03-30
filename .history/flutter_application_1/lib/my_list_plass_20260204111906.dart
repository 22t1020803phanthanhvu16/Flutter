import 'package:flutter/material.dart';
import 'package:flutter_application_1/entities/mylist.dart';
import 'package:flutter_application_1/lib/entities/mylist.dart';

class MyListPlass extends StatelessWidget {
  const MyListPlass({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hotel List")),
      body: ListView.builder(
        itemCount: mylist.listMylist.length,
        itemBuilder: (context, index) {
          return item(mylist.listMylist[index]);
        },
      ),
    );
  }

  Widget item(mylist obj) {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Card(
        child: Row(
          children: [
            Image.network(
              obj.image,
              width: 120,
              height: 120,
              fit: BoxFit.cover,
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      obj.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),

                    const SizedBox(height: 4),

                    Text(obj.location),

                    const SizedBox(height: 6),

                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          color: Colors.blue,
                          child: Text(
                            obj.rating.toString(),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Text("Đánh giá cao"),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "US\$${obj.price}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
