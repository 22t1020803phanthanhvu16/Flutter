import 'package:flutter/material.dart';
import 'DMI.dart'; 
import 'Register.dart'; 



class My_BTL extends StatelessWidget {
  My_BTL({super.key});
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("TEST BTL"), 
      backgroundColor: const Color.fromARGB(255, 159, 102, 46),),
      body: Center(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: SizedBox(
              width: 350,
              height: 400,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 144, 102, 48),
                  border: Border.all(color: Colors.black, width: 2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                      const Text(
                        "ĐĂNG NHẬP",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(221, 0, 17, 255),
                          letterSpacing: 1.5, 
                        ),
                      ),
                    const SizedBox(height: 30),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Tên người dùng',
                        border: OutlineInputBorder(),
                        fillColor: Color.fromARGB(255, 255, 217, 128),
                        filled: true,
                        prefixIcon: Icon(Icons.person),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Mật khẩu',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.lock),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              foregroundColor: Colors.white,
                            ),    
                            onPressed: () {
                              // Chuyển sang trang chủ (hoặc file mới) khi đăng nhập
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const Dmi()),
                              );
                            },
                            child: const Text('Đăng Nhập'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              foregroundColor: Colors.white,
                            ),    
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => My_Register()),
                              );
                            },
                            child: const Text('Đăng Ký'),
                           
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
