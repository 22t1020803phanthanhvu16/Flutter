import 'package:flutter/material.dart';

class text_form extends StatefulWidget {
  text_form({super.key});
final _formKey = GlobalKey<FormState>();
  @override
  State<text_form> createState() => _text_formState();
}

class _text_formState extends State<text_form> {
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    body:Form( 
    key: _formKey,
    child: Column(children: [
      TextFormField(
        decoration: InputDecoration(labelText: 'ho va ten'),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'vui long nhap du lieu';
          }
          return null;
        },
      ),
      ElevatedButton(onPressed:  ()
       {
        if (_formKey.currentState!.validate()) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Processing Data')),
          );
        }
      }, child: Text('Submit'))

    ],),
    )
    );
  }
}
