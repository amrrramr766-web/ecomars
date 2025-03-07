import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:ecomars/core/constant/color.dart';

class CusotomLangbutton extends StatelessWidget {
   final String text;
   final void Function()? onPressed;
  const CusotomLangbutton({
    super.key,
    required this.text,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10).w,
      width: double.infinity,
      child: MaterialButton(
        onPressed: onPressed,
        color: ColorApp.primaryColor,
        textColor: Colors.white,
        child:    Text(text,style: const TextStyle(fontWeight: FontWeight.bold),),
        ),
    );
  }
}
