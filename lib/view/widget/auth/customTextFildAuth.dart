// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class CustomTextFieldAuth extends StatelessWidget {
  final String textHint;
  final IconData iconField;
  final String labelText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool isNum;
  final bool obscureText;
  final void Function()? icononTap;

  const CustomTextFieldAuth({
    super.key,
    required this.textHint,
    required this.iconField,
    required this.labelText,
    required this.controller,
    required this.validator,
    required this.isNum,
    this.obscureText = false,
    this.icononTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: isNum? const TextInputType.numberWithOptions(decimal: true):
      TextInputType.text,
      obscureText: obscureText == Null || obscureText ==false?false:true,
      decoration: InputDecoration(
        hintText: textHint,
        labelText: labelText,
        prefixIcon: InkWell(onTap: icononTap,child: Icon(iconField),),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      validator: validator,
    );
  }
}
