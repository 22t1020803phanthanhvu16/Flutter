import 'package:flutter/material.dart';
import 'package:flutter_application_1/entities/classroom.dart';

class MyClassroom extends StatelessWidget {
  const MyClassroom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [

          // ===== THÔNG TIN CÁ NHÂN =====
          Container(
            padding: const EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: const [
                    Text(
                      "Hồ Khánh Huyền",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "huyen@email.com",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 10),
                const CircleAvatar(
                  radius: 22,
                  backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/150?img=3"),
                )
              ],
            ),
          ),

          // ===== DANH SÁCH LỚP =====
          ...List.generate(
            Classroom.listClassroom.length,
            (index) => item(Classroom.listClassroom[index]),
          ),
        ],
      ),
    );
  }

  Widget item(Classroom obj) {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(
            obj.imageUrl ??
                'https://images.unsplash.com/photo-1768325400062-2b63fec226c3?q=80&w=1175&auto=format&fit=crop',
          ),
          fit: BoxFit.cover,
        ),
      ),
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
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
                    obj.name ?? 'ten lop khong ton tai',
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  Text(
                    obj.room ?? '0000',
                    style: const TextStyle(fontSize: 15, color: Colors.white),
                  ),
                ],
              ),
              Text(
                '${obj.count ?? 0} hoc vien',
                style: const TextStyle(
                    fontSize: 15,
                    color: Color.fromARGB(255, 22, 0, 220)),
              ),
            ],
          ),
          const Icon(Icons.more_horiz, color: Colors.white),
        ],
      ),
    );
  }
}