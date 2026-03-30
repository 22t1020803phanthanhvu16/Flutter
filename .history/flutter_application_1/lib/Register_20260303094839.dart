import 'package:flutter/material.dart';

class My_Register extends StatelessWidget {
  My_Register({super.key});
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('đăng ký tài khoản'),
        centerTitle: true,
        border: Border(bottom: BorderSide(color: Colors.blue, width: 2)),
      ),
      body:Form(
      key: _formKey,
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
    );
  }
}