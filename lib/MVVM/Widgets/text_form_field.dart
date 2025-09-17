import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool? obSecureText;
  const CustomFormField({
    super.key,
    required this.hintText,
    required this.controller,
    required this.validator,
    this.obSecureText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obSecureText ?? false,
      controller: controller,
      validator: (value){
        if(value!.isEmpty){
          return 'Thea value are requred';
        }
      },
      decoration: InputDecoration(
          hint: Text(hintText),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red, width: 2.0),
          )


      ),
    );
  }
}
