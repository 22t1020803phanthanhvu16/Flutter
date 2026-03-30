import 'package:flutter/material.dart';

class My_login extends StatelessWidget {
  My_login({super.key});
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Padding(
          
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 200),
                    child: Center(
            child: Container(
              
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 198, 198, 198),
                border: Border.all(
                  color: const Color.fromARGB(255, 0, 0, 0),
                  width: 2,
                  
                ),
                
                borderRadius: BorderRadius.circular(15),
                
              ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              TextFormField(
                controller: TextEditingController(),
                decoration: const InputDecoration(
                  labelText: 'Tên người dùng',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'vui lòng nhập tên người dùng';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: TextEditingController(),
                decoration: const InputDecoration(
                  labelText: 'Mật khẩu',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'vui lòng nhập mật khẩu';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Processing Data')),
                    );
                  }
                },

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.login),
                    SizedBox(width: 10),
                    Text('Đăng Nhập'),
                    SizedBox(width: 40),
                    Icon(Icons.person_add),
                    SizedBox(width: 5),
                    Text('Đăng Ký'),
                  ],
                ),
                
              ),
            ],
          ),
        ),
      ),
    )
      ),
    );
  }
  
  text(String s) {}
}