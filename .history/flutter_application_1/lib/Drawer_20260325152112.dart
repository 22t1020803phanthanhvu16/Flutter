import 'package:flutter/material.dart';
import 'package:flutter_application_1/BTL.dart';
import 'package:flutter_application_1/My_List_Plass.dart';
import 'package:flutter_application_1/button.dart';
import 'package:flutter_application_1/entities/classroom.dart';
import 'package:flutter_application_1/login.dart';
import 'package:flutter_application_1/my_home.dart';
import 'package:flutter_application_1/my_product.dart';


class Mydrawer extends StatelessWidget {
  const Mydrawer({super.key});

  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('Danh sách lớp học'),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text(
                    'Hồ Khánh Huyền',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                  Text(
                    'Sinh viên',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color.fromARGB(179, 0, 0, 0),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 8),
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(
                  'https://i.pravatar.cc/150?img=3',
                ),
              ),
            ],
          ),
        ),
      ],
    ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text('Phan Thanh VŨ'),
              accountEmail: Text('phanthanhvu@gmail.com'),
              currentAccountPicture: CircleAvatar(
                child: Icon(Icons.person, size: 30),
              ),
              decoration: BoxDecoration(color: Colors.blue),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Trang chủ'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
             
              title: const Text('MYlistPlass'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MyListPlass()),
                );
              },
            ),
            ListTile(
             
              title: const Text('MYproduct'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MyProduct()),
                );
              },
            ),
            ListTile(
             
              title: const Text('BTL'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>  My_BTL()),
                );
              },
            ),
            ListTile(
              title: const Text('My Home'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MyPlace()),
                );
              },
            ),
            ListTile(
              title: const Text('login'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => My_login()),
                );
              },
            ),
              ListTile(
                title: const Text("button"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => My_Button()), // Tên class phải khớp với file bạn tạo
                  );
                },
              ),
            const Divider(),

            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Đăng xuất'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: ListView(
        children: List.generate(
          Classroom.listClassroom.length,
          (index) => item(Classroom.listClassroom[index]),
        ),
      ),
    );
  }

  Widget item(Classroom obj) {
    return Container(
      height: 150,
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(
            obj.imageUrl ??
                'https://images.unsplash.com/photo-1768325400062-2b63fec226c3?q=80&w=1175&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          ),
          fit: BoxFit.cover,
        ),
      ),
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
                    obj.name ?? 'Tên lớp không tồn tại',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    obj.room ?? '0000',
                    style: const TextStyle(fontSize: 15, color: Colors.white),
                  ),
                ],
              ),
              Text(
                '${obj.count ?? 0} học viên',
                style: const TextStyle(
                  fontSize: 15,
                  color: Color.fromARGB(255, 22, 0, 220),
                ),
              ),
            ],
          ),
          const Icon(Icons.more_horiz, color: Colors.white),
        ],
      ),
    );
  }
}
