import 'package:flutter/material.dart';

class My_Register extends StatelessWidget {
  My_Register({super.key});
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Trang Đăng Ký")),
      body: Center(
        child: SingleChildScrollView(
          child: SizedBox(
            width: 350,
            height: 550,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 227, 227, 227),
                border: Border.all(color: Colors.black, width: 2),
                borderRadius: BorderRadius.circular(15),
              ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        
        children: [
          
        TextFormField(
          controller: TextEditingController(),
          decoration: InputDecoration(labelText: 'Ten nguoi dung'
          ,border:OutlineInputBorder(),
          prefixIcon: Icon(Icons.person),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'vui long nhap ten nguoi dung';
            }
            return null;
          },
          
        ),
        const SizedBox(height: 20,),
        TextFormField(
          
          controller: TextEditingController(),
          decoration: InputDecoration(labelText: 'Mat khau',
          border:OutlineInputBorder(),
          prefixIcon: Icon(Icons.lock),),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'vui long nhap mat khau';
            }
            return null;
          },
      ),
      const SizedBox(height: 20,),
      TextFormField(
          controller: TextEditingController(),
          decoration: InputDecoration(labelText: 'Ten nguoi dung'
          ,border:OutlineInputBorder(),
          prefixIcon: Icon(Icons.person),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'vui long nhap ten nguoi dung';
            }
            return null;
          },
          
        ),
        const SizedBox(height: 20,),
        TextFormField(
          controller: TextEditingController(),
          decoration: InputDecoration(labelText: 'Ten nguoi dung'
          ,border:OutlineInputBorder(),
          prefixIcon: Icon(Icons.person),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'vui long nhap ten nguoi dung';
            }
            return null;
          },         
        ),
     ] )
      )
    )
  )
 )
    );
  }
}