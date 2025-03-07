// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:ecomars/core/constant/color.dart';

class CustomLoginButton extends StatelessWidget {
  final String buttonName;
  final void Function()? onPressed; // ✅ استخدم void بدلاً من Void

  const CustomLoginButton({
    super.key,
    required this.buttonName,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 40.h,
      decoration: BoxDecoration(
        color: ColorApp.primaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: MaterialButton(
        padding: const EdgeInsets.symmetric(vertical: 10),
        onPressed: onPressed,
        child: Text(buttonName),
      ),
    );
  }
}
